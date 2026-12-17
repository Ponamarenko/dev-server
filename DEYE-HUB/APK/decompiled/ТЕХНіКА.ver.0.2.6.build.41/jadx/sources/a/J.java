package a;

import java.io.FilterInputStream;
import java.io.InputStream;
import java.net.Socket;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.util.concurrent.TimeUnit;
import java.util.function.BooleanSupplier;

/* JADX INFO: loaded from: classes.dex */
public final class J extends FilterInputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ long f13a;
    public final /* synthetic */ BooleanSupplier b;
    public final /* synthetic */ Socket c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public J(InputStream inputStream, long j, BooleanSupplier booleanSupplier, Socket socket) {
        super(inputStream);
        this.f13a = j;
        this.b = booleanSupplier;
        this.c = socket;
    }

    public final void a() throws SocketException, SocketTimeoutException {
        long jNanoTime = this.f13a - System.nanoTime();
        if (this.b.getAsBoolean() || jNanoTime <= 0) {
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
