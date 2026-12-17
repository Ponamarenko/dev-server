package a;

import java.io.EOFException;
import java.io.IOException;
import java.net.ConnectException;
import java.net.NoRouteToHostException;
import java.net.Socket;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.Locale;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class I implements J0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f13a;
    public Object b;

    public I() {
        this.f13a = new ArrayDeque();
        this.b = new SimpleDateFormat("HH:mm:ss.SSS", Locale.ROOT);
    }

    /* JADX WARN: Code duplicated, block: B:128:0x0134 A[RETURN] */
    public static int g(Exception exc) {
        if (exc instanceof W0) {
            return 11;
        }
        if (exc instanceof U0) {
            return 14;
        }
        if (exc instanceof S0) {
            return 13;
        }
        if (exc instanceof c1) {
            return ((c1) exc).f45a == 6 ? 15 : 16;
        }
        if (exc instanceof SecurityException) {
            return 12;
        }
        if (exc instanceof SocketTimeoutException) {
            return 1;
        }
        if (exc instanceof NoRouteToHostException) {
            return 2;
        }
        if (exc instanceof ConnectException) {
            return 3;
        }
        if (exc instanceof SocketException) {
            return 4;
        }
        if (exc instanceof EOFException) {
            return 5;
        }
        if (!(exc instanceof IOException)) {
            return 21;
        }
        String message = exc.getMessage();
        if (message == null) {
            return 20;
        }
        switch (message.hashCode()) {
            case -1912714664:
                return !message.equals("Invalid FC03 response") ? 20 : 8;
            case -1750919892:
                if (message.equals("Truncated V5 header")) {
                    return 6;
                }
                return 20;
            case -1705376334:
                return !message.equals("Invalid Modbus frame length") ? 20 : 8;
            case -965047083:
                return !message.equals("Invalid V5 frame") ? 20 : 8;
            case -700291387:
                return !message.equals("Invalid Modbus TCP header") ? 20 : 8;
            case -666829346:
                return !message.equals("No matching V5 response") ? 20 : 9;
            case -404458077:
                return !message.equals("Wi-Fi не підключено. Підключи телефон до мережі логера") ? 20 : 17;
            case 162935714:
                return !message.equals("Logger closed connection") ? 20 : 5;
            case 231519690:
                return !message.equals("V5 checksum mismatch") ? 20 : 7;
            case 353302352:
                return !message.equals("Invalid V5 payload length") ? 20 : 8;
            case 440574574:
                return !message.equals("IP поза локальною підмережею Wi-Fi") ? 20 : 18;
            case 496248558:
                if (message.equals("Truncated V5 frame")) {
                    return 6;
                }
                return 20;
            case 500955715:
                return !message.equals("V5 frame start not found") ? 20 : 8;
            case 604751347:
                return !message.equals("Wrong Modbus unit") ? 20 : 10;
            case 809214780:
                return !message.equals("Modbus CRC mismatch") ? 20 : 7;
            case 1094056830:
                return !message.equals("No matching Modbus TCP response") ? 20 : 9;
            case 1401501534:
                return !message.equals("Мережа змінилася. Повтори пошук") ? 20 : 19;
            case 1504740130:
                return !message.equals("Unexpected logger response") ? 20 : 9;
            case 1595648202:
                return !message.equals("Invalid Modbus exception CRC") ? 20 : 7;
            case 1815495397:
                return !message.equals("Unexpected Modbus register count") ? 20 : 8;
            case 1877937625:
                return !message.equals("Wrong Modbus device address") ? 20 : 10;
            default:
                return 20;
        }
    }

    public static String h(ArrayList arrayList) {
        if (arrayList.size() > 100) {
            throw new IllegalArgumentException();
        }
        StringBuilder sb = new StringBuilder("TEHNIKA Android 0.2.7\nLog v2 | local time | ms = stage duration");
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            H h = (H) obj;
            sb.append('\n');
            sb.append(h.f12a);
            sb.append(' ');
            sb.append(h.b);
        }
        return sb.toString();
    }

    public synchronized void a(long j, String str) {
        try {
            if (((ArrayDeque) this.f13a).size() == 100) {
                ((ArrayDeque) this.f13a).removeFirst();
            }
            ((ArrayDeque) this.f13a).addLast(new H(((SimpleDateFormat) this.b).format(new Date(j)), str));
        } catch (Throwable th) {
            throw th;
        }
    }

    public void d(int i, boolean z, G g) {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        if (i == 1) {
            str = "SINGLE";
        } else if (i == 2) {
            str = "GROUP_1";
        } else {
            if (i != 3) {
                throw null;
            }
            str = "GROUP_2";
        }
        StringBuilder sb = new StringBuilder(str);
        sb.append(z ? " TCP " : " V5 ");
        int i2 = g.f10a;
        switch (i2) {
            case 1:
                str2 = "OPEN";
                break;
            case 2:
                str2 = "RESUME";
                break;
            case 3:
                str2 = "STOP";
                break;
            case 4:
                str2 = "DEMO_ENTER";
                break;
            case 5:
                str2 = "DEMO_EXIT";
                break;
            case 6:
                str2 = "SAVED";
                break;
            case 7:
                str2 = "MANUAL";
                break;
            case 8:
                str2 = "FROM_SEARCH";
                break;
            case 9:
                str2 = "GROUP";
                break;
            case 10:
                str2 = "PERMISSION";
                break;
            case 11:
                str2 = "ERROR";
                break;
            case 12:
                str2 = "PROFILE_REQUIRED";
                break;
            case 13:
                str2 = "WIFI_AVAILABLE";
                break;
            case 14:
                str2 = "WIFI_LOST";
                break;
            case 15:
                str2 = "WIFI_OFF";
                break;
            case 16:
                str2 = "PHONE_VPN_ON";
                break;
            case 17:
                str2 = "PHONE_VPN_OFF";
                break;
            case 18:
                str2 = "DEFAULT_AVAILABLE";
                break;
            case 19:
                str2 = "DEFAULT_LOST";
                break;
            case 20:
                str2 = "ROUTE_CHANGED";
                break;
            case 21:
                str2 = "DEFAULT_WIFI";
                break;
            case 22:
                str2 = "DEFAULT_CELLULAR";
                break;
            case 23:
                str2 = "DEFAULT_VPN";
                break;
            case 24:
                str2 = "DEFAULT_OTHER";
                break;
            case 25:
                str2 = "SEARCH_V5";
                break;
            case 26:
                str2 = "SEARCH_MODBUS";
                break;
            case 27:
                str2 = "SEARCH_FAILED";
                break;
            case 28:
                str2 = "SEARCH_CANCELLED";
                break;
            case 29:
                str2 = "SEARCH_EMPTY";
                break;
            case 30:
                str2 = "SEARCH_CANDIDATES";
                break;
            case 31:
                str2 = "SEARCH_PARTIAL_EMPTY";
                break;
            case 32:
                str2 = "SEARCH_PARTIAL_CANDIDATES";
                break;
            case 33:
                str2 = "RECOVERY_ATTEMPT";
                break;
            case 34:
                str2 = "RECOVERY_START";
                break;
            case 35:
                str2 = "RECOVERY_OUTSIDE_LAN";
                break;
            case 36:
                str2 = "RECOVERY_UNAVAILABLE";
                break;
            case 37:
                str2 = "RECOVERY_CANCELLED";
                break;
            case 38:
                str2 = "RECOVERY_FAILED";
                break;
            case 39:
                str2 = "RECOVERY_NO_NEW_ADDRESS";
                break;
            case 40:
                str2 = "RECOVERY_CANDIDATE";
                break;
            case 41:
                str2 = "CONNECTING";
                break;
            case 42:
                str2 = "FIRST_DATA";
                break;
            case 43:
                str2 = "FIRST_DATA_AFTER_RETRY";
                break;
            case 44:
                str2 = "RESTORED";
                break;
            case 45:
                str2 = "FALLBACK";
                break;
            case 46:
                str2 = "OPTIONAL_FAILED";
                break;
            case 47:
                str2 = "INCOMPLETE_PV";
                break;
            case 48:
                str2 = "RETRY_FAST";
                break;
            case 49:
                str2 = "RETRY_NEXT_CYCLE";
                break;
            case 50:
                str2 = "HALTED";
                break;
            default:
                str2 = "null";
                break;
        }
        sb.append(str2);
        if (i2 != 41) {
            sb.append(' ');
            switch (g.b) {
                case 1:
                    str3 = "UNSELECTED";
                    break;
                case 2:
                    str3 = "WIFI_SPECIFIC";
                    break;
                case 3:
                    str3 = "WIFI_DEFAULT";
                    break;
                case 4:
                    str3 = "WIFI_PIN";
                    break;
                case 5:
                    str3 = "VPN_PIN";
                    break;
                case 6:
                    str3 = "PHONE_VPN_SYSTEM";
                    break;
                case 7:
                    str3 = "WIFI_PREFERRED";
                    break;
                case 8:
                    str3 = "WIFI_FALLBACK";
                    break;
                case 9:
                    str3 = "WIFI_LOCAL";
                    break;
                default:
                    str3 = "null";
                    break;
            }
            sb.append(str3);
            sb.append(' ');
            switch (g.c) {
                case 1:
                    str4 = "ROUTE";
                    break;
                case 2:
                    str4 = "TCP_CONNECT";
                    break;
                case 3:
                    str4 = "IDENTIFY";
                    break;
                case 4:
                    str4 = "FIRST_READ";
                    break;
                case 5:
                    str4 = "POLL";
                    break;
                case 6:
                    str4 = "EXTRA_PV";
                    break;
                case 7:
                    str4 = "TILES";
                    break;
                default:
                    str4 = "null";
                    break;
            }
            sb.append(str4);
            int i3 = g.d;
            if (i3 != 0) {
                sb.append(' ');
                switch (i3) {
                    case 1:
                        str5 = "TIMEOUT";
                        break;
                    case 2:
                        str5 = "NO_ROUTE";
                        break;
                    case 3:
                        str5 = "CONNECT_FAILED";
                        break;
                    case 4:
                        str5 = "SOCKET_ERROR";
                        break;
                    case 5:
                        str5 = "PEER_CLOSED";
                        break;
                    case 6:
                        str5 = "TRUNCATED";
                        break;
                    case 7:
                        str5 = "CHECKSUM";
                        break;
                    case 8:
                        str5 = "INVALID_FRAME";
                        break;
                    case 9:
                        str5 = "UNMATCHED_RESPONSE";
                        break;
                    case 10:
                        str5 = "WRONG_UNIT";
                        break;
                    case 11:
                        str5 = "SN_MISMATCH";
                        break;
                    case 12:
                        str5 = "ACCESS_DENIED";
                        break;
                    case 13:
                        str5 = "INVALID_SAMPLE";
                        break;
                    case 14:
                        str5 = "PROFILE";
                        break;
                    case 15:
                        str5 = "MODBUS_BUSY";
                        break;
                    case 16:
                        str5 = "MODBUS_REJECTED";
                        break;
                    case 17:
                        str5 = "WIFI_UNAVAILABLE";
                        break;
                    case 18:
                        str5 = "OUTSIDE_LAN";
                        break;
                    case 19:
                        str5 = "NETWORK_CHANGED";
                        break;
                    case 20:
                        str5 = "IO";
                        break;
                    case 21:
                        str5 = "OTHER";
                        break;
                    default:
                        str5 = "null";
                        break;
                }
                sb.append(str5);
            }
            sb.append(' ');
            sb.append(g.e);
            sb.append("ms");
        }
        a(g.f, sb.toString());
    }

    public C0000a e(String str, int i) {
        return (C0000a) ((LinkedHashMap) this.f13a).get(String.valueOf(str) + ":" + i);
    }

    public void f(int i) {
        String str;
        if (i != 0) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            switch (i) {
                case 1:
                    str = "OPEN";
                    break;
                case 2:
                    str = "RESUME";
                    break;
                case 3:
                    str = "STOP";
                    break;
                case 4:
                    str = "DEMO_ENTER";
                    break;
                case 5:
                    str = "DEMO_EXIT";
                    break;
                case 6:
                    str = "SAVED";
                    break;
                case 7:
                    str = "MANUAL";
                    break;
                case 8:
                    str = "FROM_SEARCH";
                    break;
                case 9:
                    str = "GROUP";
                    break;
                case 10:
                    str = "PERMISSION";
                    break;
                case 11:
                    str = "ERROR";
                    break;
                case 12:
                    str = "PROFILE_REQUIRED";
                    break;
                case 13:
                    str = "WIFI_AVAILABLE";
                    break;
                case 14:
                    str = "WIFI_LOST";
                    break;
                case 15:
                    str = "WIFI_OFF";
                    break;
                case 16:
                    str = "PHONE_VPN_ON";
                    break;
                case 17:
                    str = "PHONE_VPN_OFF";
                    break;
                case 18:
                    str = "DEFAULT_AVAILABLE";
                    break;
                case 19:
                    str = "DEFAULT_LOST";
                    break;
                case 20:
                    str = "ROUTE_CHANGED";
                    break;
                case 21:
                    str = "DEFAULT_WIFI";
                    break;
                case 22:
                    str = "DEFAULT_CELLULAR";
                    break;
                case 23:
                    str = "DEFAULT_VPN";
                    break;
                case 24:
                    str = "DEFAULT_OTHER";
                    break;
                case 25:
                    str = "SEARCH_V5";
                    break;
                case 26:
                    str = "SEARCH_MODBUS";
                    break;
                case 27:
                    str = "SEARCH_FAILED";
                    break;
                case 28:
                    str = "SEARCH_CANCELLED";
                    break;
                case 29:
                    str = "SEARCH_EMPTY";
                    break;
                case 30:
                    str = "SEARCH_CANDIDATES";
                    break;
                case 31:
                    str = "SEARCH_PARTIAL_EMPTY";
                    break;
                case 32:
                    str = "SEARCH_PARTIAL_CANDIDATES";
                    break;
                case 33:
                    str = "RECOVERY_ATTEMPT";
                    break;
                case 34:
                    str = "RECOVERY_START";
                    break;
                case 35:
                    str = "RECOVERY_OUTSIDE_LAN";
                    break;
                case 36:
                    str = "RECOVERY_UNAVAILABLE";
                    break;
                case 37:
                    str = "RECOVERY_CANCELLED";
                    break;
                case 38:
                    str = "RECOVERY_FAILED";
                    break;
                case 39:
                    str = "RECOVERY_NO_NEW_ADDRESS";
                    break;
                case 40:
                    str = "RECOVERY_CANDIDATE";
                    break;
                case 41:
                    str = "CONNECTING";
                    break;
                case 42:
                    str = "FIRST_DATA";
                    break;
                case 43:
                    str = "FIRST_DATA_AFTER_RETRY";
                    break;
                case 44:
                    str = "RESTORED";
                    break;
                case 45:
                    str = "FALLBACK";
                    break;
                case 46:
                    str = "OPTIONAL_FAILED";
                    break;
                case 47:
                    str = "INCOMPLETE_PV";
                    break;
                case 48:
                    str = "RETRY_FAST";
                    break;
                case 49:
                    str = "RETRY_NEXT_CYCLE";
                    break;
                case 50:
                    str = "HALTED";
                    break;
                default:
                    throw null;
            }
            a(jCurrentTimeMillis, str);
        }
    }

    @Override // a.J0
    public Socket i(F f) {
        MainActivity mainActivity = ((F0) this.f13a).f;
        C0000a c0000a = (C0000a) this.b;
        return MainActivity.a(mainActivity, c0000a, c0000a, null, f);
    }

    public ArrayList j() {
        return new ArrayList(((LinkedHashMap) this.f13a).values());
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public void k(String str) {
        switch (str.hashCode()) {
            case -1095382695:
                if (!str.equals("permission-denied")) {
                    return;
                }
                break;
            case -517618225:
                if (!str.equals("permission")) {
                    return;
                }
                break;
            case -53480637:
                if (str.equals("profile-required")) {
                    f(12);
                    return;
                }
                return;
            case 96784904:
                if (str.equals("error")) {
                    f(11);
                    return;
                }
                return;
            case 158634593:
                if (!str.equals("permission-settings")) {
                    return;
                }
                break;
            default:
                return;
        }
        f(10);
    }

    public I(ArrayList arrayList, C0000a c0000a) {
        this.f13a = new LinkedHashMap();
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            C0000a c0000a2 = (C0000a) obj;
            if (c0000a2 != null) {
                ((LinkedHashMap) this.f13a).put(c0000a2.b(), c0000a2);
            }
        }
        if (c0000a != null) {
            ((LinkedHashMap) this.f13a).put(c0000a.b(), c0000a);
            this.b = c0000a;
        }
    }

    public I(C0000a c0000a, String[] strArr) {
        this.f13a = c0000a;
        this.b = (String[]) strArr.clone();
    }

    public I(F0 f0, C0000a c0000a) {
        this.f13a = f0;
        this.b = c0000a;
    }
}
