package a;

import java.io.InputStream;
import java.net.Socket;
import java.net.SocketException;
import java.net.SocketTimeoutException;

/* JADX INFO: loaded from: classes.dex */
public final class Y0 extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Socket f35a;
    public final InputStream b;
    public final long c;
    public final int d;

    public Y0(Socket socket, long j, int i) {
        this.f35a = socket;
        this.b = socket.getInputStream();
        this.c = j;
        this.d = i;
    }

    public final void a() throws SocketException, SocketTimeoutException {
        long jNanoTime = this.c - System.nanoTime();
        if (jNanoTime <= 0) {
            throw new SocketTimeoutException("Frame deadline exceeded");
        }
        int i = this.d;
        if (i <= 0) {
            i = 5000;
        }
        this.f35a.setSoTimeout((int) Math.max(1L, Math.min(i, (jNanoTime + 999999) / 1000000)));
    }

    @Override // java.io.InputStream
    public final int read() throws SocketException, SocketTimeoutException {
        a();
        return this.b.read();
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i, int i2) throws SocketException, SocketTimeoutException {
        a();
        return this.b.read(bArr, i, i2);
    }
}
