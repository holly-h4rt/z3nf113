package com.n1g31.z3nf113

import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.net.InetSocketAddress
import java.net.Proxy
import java.net.ProxySelector
import java.net.URI

/**
 * Reads the Android **system HTTP proxy** (the one set manually in Wi-Fi
 * advanced settings).
 *
 * Why a native implementation is needed: Dart's `HttpClient` does **not** use
 * the system proxy by default, and `HttpClient.findProxyFromEnvironment` only
 * reads process environment variables (`http_proxy` etc.). Android app
 * processes do not have those variables, so on Android the call is a no-op.
 * The only way to obtain the system proxy is via Java's `ProxySelector`,
 * which is why this tiny native bridge exists.
 *
 * ⚠️ **VPN / global-proxy tools do not need this**: those tools intercept at
 * the network layer transparently; the app never sees them. This interface
 * only serves the "manually configured proxy" case.
 *
 * Iron rule (same as CrashForensics): **public APIs only**, **every entry
 * point try/catch(Throwable)**. If the proxy cannot be read, quietly return
 * null (Dart falls back to direct connection); never let proxy lookup affect
 * update checks.
 */
object NetProxy {

    private const val CHANNEL = "com.n1g31.z3nf113/net_proxy"

    /** Probe URI: any https address is enough for ProxySelector to decide. */
    private const val PROBE_URL = "https://api.github.com"

    fun registerChannel(messenger: BinaryMessenger) {
        try {
            MethodChannel(messenger, CHANNEL).setMethodCallHandler { call, rawResult ->
            val result = rawResult.replyOnce()
                try {
                    when (call.method) {
                        "getHttpProxy" -> result.success(querySystemProxy())
                        else -> result.notImplemented()
                    }
                } catch (t: Throwable) {
                    // A single query failure is not a channel failure: return
                    // null (= direct) which is more useful than an error.
                    result.success(null)
                }
            }
        } catch (t: Throwable) {
            // Registration failure must not prevent the app from starting.
        }
    }

    /**
     * Returns `"host:port"`; returns `null` when there is no proxy or the
     * lookup fails.
     *
     * The lookup itself only reads system settings (no network I/O) and may
     * be called on the main thread.
     */
    private fun querySystemProxy(): String? {
        // ① Prefer ProxySelector: Android's default implementation reflects
        // the current network (Wi-Fi) proxy settings.
        try {
            val selector = ProxySelector.getDefault()
            if (selector != null) {
                val proxies = selector.select(URI(PROBE_URL))
                val proxy = proxies?.firstOrNull()
                if (proxy != null && proxy.type() == Proxy.Type.HTTP) {
                    val address = proxy.address()
                    if (address is InetSocketAddress) {
                        val host = address.hostString
                        val port = address.port
                        if (!host.isNullOrBlank() && port > 0) {
                            return "$host:$port"
                        }
                    }
                }
            }
        } catch (t: Throwable) {
            // Fall through to ②
        }

        // ② Fallback: some custom ROMs only set JVM system properties
        // (stock Android usually does not, but it is harmless).
        try {
            val host = System.getProperty("http.proxyHost")
            val port = System.getProperty("http.proxyPort")
            if (!host.isNullOrBlank() && !port.isNullOrBlank()) {
                return "$host:$port"
            }
        } catch (t: Throwable) {
            // ignore
        }

        return null
    }
}
