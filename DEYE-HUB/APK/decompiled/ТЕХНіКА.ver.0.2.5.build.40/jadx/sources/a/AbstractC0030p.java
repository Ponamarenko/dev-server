package a;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.HashMap;
import java.util.Locale;

/* JADX INFO: renamed from: a.p, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0030p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f65a;

    static {
        HashMap map = new HashMap();
        f65a = map;
        int[] iArr = new int[7];
        iArr[0] = 1;
        iArr[3] = 15000;
        map.put("b961072acaf15b01aad7bf9515c6b404c80ef7416ed68ecf43a63937e32df2e9", iArr);
        int[] iArr2 = new int[7];
        iArr2[3] = 15000;
        map.put("4bf964255ab84b21fe3f10ea6e81ea3012f260b07aeaefa6fdf51f8838880a73", iArr2);
        int[] iArr3 = new int[7];
        iArr3[1] = 1;
        map.put("ae3fa36edebf2aa2a21a34cacfd3689cc0d4e8e1b66a530e9f95c440049a2b6d", iArr3);
        int[] iArr4 = new int[7];
        iArr4[3] = 15000;
        iArr4[4] = 250;
        map.put("ae8d97ad94fbf31f372813193948cff3647730932a3fe255247f55972900c254", iArr4);
        map.put("1ac8c78ad9b75b37709319c9e952e17e02d05ad54145f5646d17853cf10aa5e1", new int[]{0, 0, 0, 21690, 290, 14000, 0});
        map.put("c47626b63007cef1407feece26400781ea3367bd13ba7a6ffebf7f7ca75a8088", new int[]{1, 1, 0, 15000, 0, 0, 16000});
        int[] iArr5 = new int[7];
        iArr5[3] = 15000;
        map.put("9ab88228efff27313346dfffe7048861f50499f1e15646206d3a3b608c7515a2", iArr5);
        int[] iArr6 = new int[7];
        iArr6[3] = 15000;
        map.put("343472e9d9017af366e00e013c101c060507f675323157059a99de06b76ea55c", iArr6);
        int[] iArr7 = new int[7];
        iArr7[2] = 3000;
        map.put("09b23aad4be1e795d9556dd5ebed3235d22812b4f855943c28129b4915fd6b6e", iArr7);
    }

    public static String a(int[] iArr) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 23; i++) {
            if (i > 0) {
                sb.append(",");
            }
            sb.append(iArr[i]);
        }
        return b(sb.toString());
    }

    public static String b(String str) {
        try {
            byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : bArrDigest) {
                sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
            }
            return sb.toString();
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
    }
}
