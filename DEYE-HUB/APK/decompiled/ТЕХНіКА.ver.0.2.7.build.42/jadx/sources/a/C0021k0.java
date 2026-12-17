package a;

import android.net.Uri;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.Collections;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.k0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0021k0 extends WebViewClient {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MainActivity f66a;

    public C0021k0(MainActivity mainActivity) {
        this.f66a = mainActivity;
    }

    @Override // android.webkit.WebViewClient
    public final WebResourceResponse shouldInterceptRequest(WebView webView, WebResourceRequest webResourceRequest) {
        String str;
        Uri url = webResourceRequest.getUrl();
        String path = url.getPath();
        if ("GET".equals(webResourceRequest.getMethod()) && "https".equals(url.getScheme()) && "appassets.androidplatform.net".equals(url.getHost()) && ((url.getPort() == -1 || url.getPort() == 443) && path != null && path.startsWith("/assets/") && !path.contains("..") && url.getQuery() == null)) {
            String strSubstring = path.substring(8);
            if (strSubstring.matches("[A-Za-z0-9_./-]+")) {
                try {
                    if (strSubstring.endsWith(".js")) {
                        str = "application/javascript";
                    } else if (strSubstring.endsWith(".css")) {
                        str = "text/css";
                    } else if (strSubstring.endsWith(".html")) {
                        str = "text/html";
                    } else if (strSubstring.endsWith(".svg")) {
                        str = "image/svg+xml";
                    } else {
                        str = strSubstring.endsWith(".webp") ? "image/webp" : "text/plain";
                    }
                    WebResourceResponse webResourceResponse = new WebResourceResponse(str, "UTF-8", this.f66a.getAssets().open(strSubstring));
                    webResourceResponse.setResponseHeaders(Collections.singletonMap("X-Content-Type-Options", "nosniff"));
                    return webResourceResponse;
                } catch (IOException unused) {
                }
            }
        }
        return new WebResourceResponse("text/plain", "UTF-8", new ByteArrayInputStream(new byte[0]));
    }

    @Override // android.webkit.WebViewClient
    public final boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
        return true;
    }
}
