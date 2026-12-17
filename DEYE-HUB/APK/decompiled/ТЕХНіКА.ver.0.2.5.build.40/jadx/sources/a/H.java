package a;

import java.io.FilterInputStream;
import java.io.InputStream;
import java.net.Socket;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class H extends FilterInputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ long f10a;
    public final /* synthetic */ C0047z b;
    public final /* synthetic */ Socket c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public H(InputStream inputStream, long j, C0047z c0047z, Socket socket) {
        super(inputStream);
        this.f10a = j;
        this.b = c0047z;
        this.c = socket;
    }

    public final void a() throws SocketException, SocketTimeoutException {
        long jNanoTime = this.f10a - System.nanoTime();
        if (this.b.f84a.k() || jNanoTime <= 0) {
            throw new SocketTimeoutException("Identity listen complete");
        }
        this.c.setSoTimeout((int) Math.max(1L, Math.min(2147483647L, TimeUnit.NANOSECONDS.toMillis(jNanoTime))));
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public final int read() throws SocketException, SocketTimeoutException {
        a();
        return ((FilterInputStream) this).in.read();
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public final int read(byte[] bArr, int i, int i2) throws SocketException, SocketTimeoutException {
        a();
        return ((FilterInputStream) this).in.read(bArr, i, i2);
    }
}
