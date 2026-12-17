package a;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.function.BooleanSupplier;

/* JADX INFO: renamed from: a.o, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0028o {
    public static volatile int d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String[] f72a = {"io_mode_select", "generator_power_sensor", "generator_binary_sensor", "generator_grid_side_switch", "battery_capacity_number", "battery_shutdown_soc_number", "battery_control_mode_select", "battery_operation_mode_select", "battery_current_sensor", "battery_voltage_sensor", "battery_power_sensor", "battery_sensor", "date_time_datetime", "time_of_use_select", "program_1_time_time", "program_1_soc_number", "program_1_charging_select", "program_2_time_time", "program_2_soc_number", "program_2_charging_select", "program_3_time_time", "program_3_soc_number", "program_3_charging_select", "program_4_time_time", "program_4_soc_number", "program_4_charging_select", "program_5_time_time", "program_5_soc_number", "program_5_charging_select", "program_6_time_time", "program_6_soc_number", "program_6_charging_select"};
    public static final String[] b = {"battery_capacity_number", "battery_shutdown_soc_number", "battery_control_mode_select", "battery_operation_mode_select", "battery_current_sensor", "battery_voltage_sensor", "battery_power_sensor", "battery_sensor"};
    public static final String[] c = {"Disabled", "Grid", "Generator", "Both"};
    public static volatile boolean e = true;
    public static final String[][] f = {new String[]{"today_production_sensor", "pv1_voltage_sensor", "pv1_current_sensor", "pv2_voltage_sensor", "pv2_current_sensor", "pv3_voltage_sensor", "pv3_current_sensor", "pv4_voltage_sensor", "pv4_current_sensor", "pv5_voltage_sensor", "pv5_current_sensor", "pv6_voltage_sensor", "pv6_current_sensor", "pv7_voltage_sensor", "pv7_current_sensor", "pv8_voltage_sensor", "pv8_current_sensor"}, new String[]{"grid_frequency_sensor", "grid_voltage_sensor", "grid_current_sensor", "grid_l1_voltage_sensor", "grid_l1_current_sensor", "grid_l2_voltage_sensor", "grid_l2_current_sensor", "grid_l3_voltage_sensor", "grid_l3_current_sensor"}, new String[]{"battery_temperature_sensor"}, new String[]{"today_load_consumption_sensor", "load_voltage_sensor", "load_current_sensor", "load_l1_voltage_sensor", "load_l1_current_sensor", "load_l2_voltage_sensor", "load_l2_current_sensor", "load_l3_voltage_sensor", "load_l3_current_sensor"}};

    public static int A(byte[] bArr, int i) {
        return (bArr[i + 1] & 255) | ((bArr[i] & 255) << 8);
    }

    public static Double B(Map map, Double d2, HashMap map2, HashMap map3) {
        boolean z;
        Map mapR = r(map.get("validation"));
        if (!mapR.isEmpty()) {
            LinkedHashMap linkedHashMap = new LinkedHashMap(mapR);
            Object obj = mapR.get("lookup");
            Object obj2 = map2.get(obj == null ? "" : String.valueOf(obj));
            String str = "min";
            if (obj2 instanceof Number) {
                Number number = (Number) obj2;
                if (Math.abs(number.doubleValue()) > 0.0d) {
                    double dAbs = Math.abs(number.doubleValue());
                    if (!linkedHashMap.containsKey("min")) {
                        linkedHashMap.put("min", Double.valueOf(-dAbs));
                    }
                    if (!linkedHashMap.containsKey("max")) {
                        linkedHashMap.put("max", Double.valueOf(dAbs));
                    }
                }
            }
            String[] strArr = {"min", "max"};
            int i = 0;
            while (i < 2) {
                String str2 = strArr[i];
                if (linkedHashMap.get(str2) instanceof Number) {
                    linkedHashMap.put(str2, Double.valueOf(q(mapR, "scale", 1.0d) * q(linkedHashMap, str2, 0.0d)));
                }
                i++;
                str = str;
            }
            String string = x(map).toString();
            Object obj3 = map.get("key");
            if (obj3 != null) {
                string = String.valueOf(obj3);
            }
            Double d3 = (Double) map3.get(string);
            double dDoubleValue = d2.doubleValue();
            boolean z2 = dDoubleValue >= q(linkedHashMap, str, -1.7976931348623157E308d) && dDoubleValue <= q(linkedHashMap, "max", Double.MAX_VALUE);
            if (d2.doubleValue() == 0.0d || d3 == null || q(mapR, "dev", 0.0d) == 0.0d || Math.abs(d2.doubleValue() - d3.doubleValue()) <= q(mapR, "dev", 0.0d)) {
                if (z2 && q(mapR, "dev", 0.0d) != 0.0d) {
                    map3.put(string, d2);
                }
                z = z2;
            } else {
                z = false;
            }
            if (!z) {
                return null;
            }
        }
        return d2;
    }

    public static boolean C(int[] iArr) {
        int i;
        return iArr.length >= 19 && iArr[0] == 3 && iArr[16] == 14464 && iArr[17] == 1 && iArr[12] == 0 && iArr[10] == 0 && (((i = iArr[8]) == 0 && iArr[18] == 515 && iArr[13] == 24613 && iArr[11] == 5924 && iArr[14] == 50029) || ((i == 0 || i == 16) && iArr[18] == 513 && iArr[13] == 21384 && iArr[11] == 5398 && iArr[14] == 50049));
    }

    public static boolean a(double d2, Double d3, Double d4) {
        if (d3 == null || d2 >= d3.doubleValue()) {
            return d4 != null && d2 > d4.doubleValue();
        }
        return true;
    }

    public static boolean b(Map map, HashMap map2) {
        for (Map.Entry entry : r(map.get("enabled_lookup")).entrySet()) {
            Object obj = map2.get(entry.getKey());
            if (obj == null || !c(entry.getValue()).contains(obj)) {
                return false;
            }
        }
        return true;
    }

    public static List c(Object obj) {
        return obj instanceof List ? (List) obj : Collections.EMPTY_LIST;
    }

    public static int d(byte[] bArr) {
        int i = 0;
        for (int i2 = 1; i2 < bArr.length - 2; i2++) {
            i += bArr[i2] & 255;
        }
        return i & 255;
    }

    public static byte[] e(byte[] bArr, long j, int i, long j2) throws IOException {
        if (bArr.length < 14 || (bArr[0] & 255) != 165 || bArr.length != ((bArr[1] & 255) | ((bArr[2] & 255) << 8)) + 13 || bArr[bArr.length - 1] != 21 || (bArr[bArr.length - 2] & 255) != d(bArr)) {
            throw new IOException("Invalid V5 frame");
        }
        int i2 = bArr[4] & 255;
        if ((bArr[3] & 255) != 16 || (bArr[5] & 255) != (i & 255) || m(bArr) != j) {
            return null;
        }
        if (i2 != 65 && i2 != 66 && i2 != 67 && i2 != 71 && i2 != 72) {
            return null;
        }
        byte[] bArr2 = new byte[23];
        bArr2[0] = -91;
        bArr2[1] = 10;
        bArr2[3] = 16;
        bArr2[4] = (byte) (i2 - 48);
        bArr2[5] = (byte) ((bArr[5] + 1) & 255);
        bArr2[6] = bArr[6];
        n(7, j, bArr2);
        bArr2[12] = 1;
        n(13, j2, bArr2);
        bArr2[21] = (byte) d(bArr2);
        bArr2[22] = 21;
        return bArr2;
    }

    public static int f(byte[] bArr, int i, int i2) {
        int i3 = 65535;
        for (int i4 = i; i4 < i + i2; i4++) {
            i3 ^= bArr[i4] & 255;
            for (int i5 = 0; i5 < 8; i5++) {
                int i6 = i3 & 1;
                i3 >>>= 1;
                if (i6 != 0) {
                    i3 ^= 40961;
                }
            }
        }
        return i3;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static T0 g(String str) {
        switch (str.hashCode()) {
            case 3385124:
                if (str.equals("p1-0")) {
                    T0 t0 = new T0("p1-0", "1 фаза · варіант 0", false);
                    LinkedHashMap linkedHashMap = t0.d;
                    linkedHashMap.put("stateCode", new Q0(new int[]{59}, false, 1.0d, -1, 0, 0, 5, null, null, false, new Q0[0]));
                    linkedHashMap.put("pv", new Q0(new int[0], false, 1.0d, -1, 1, null, null, 0, 36000, true, new Q0[]{new Q0(new int[]{186}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{187}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{188}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{189}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0])}));
                    linkedHashMap.put("grid", new Q0(new int[]{169}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap.put("load", new Q0(new int[]{178}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap.put("battery", new Q0(new int[]{190}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap.put("soc", new Q0(new int[]{184}, false, 1.0d, -1, 0, 0, 100, 0, 101, false, new Q0[0]));
                    linkedHashMap.put("gridVoltage", new Q0(new int[]{150}, false, 0.1d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap.put("gridConnected", new Q0(new int[]{194}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    return t0;
                }
                break;
            case 3385125:
                if (str.equals("p1-1")) {
                    T0 t1 = new T0("p1-1", "1 фаза · Mod 1", false);
                    LinkedHashMap linkedHashMap2 = t1.d;
                    linkedHashMap2.put("stateCode", new Q0(new int[]{59}, false, 1.0d, -1, 0, 0, 5, null, null, false, new Q0[0]));
                    linkedHashMap2.put("pv", new Q0(new int[0], false, 1.0d, -1, 1, null, null, 0, 36000, true, new Q0[]{new Q0(new int[]{186}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{187}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{188}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{189}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0])}));
                    linkedHashMap2.put("grid", new Q0(new int[]{169}, true, 10.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap2.put("load", new Q0(new int[]{178}, true, 10.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap2.put("battery", new Q0(new int[]{190}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap2.put("soc", new Q0(new int[]{184}, false, 1.0d, -1, 0, 0, 100, 0, 101, false, new Q0[0]));
                    linkedHashMap2.put("gridVoltage", new Q0(new int[]{150}, false, 0.1d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap2.put("gridConnected", new Q0(new int[]{194}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    return t1;
                }
                break;
            case 3385126:
                if (str.equals("p1-2")) {
                    T0 t2 = new T0("p1-2", "1 фаза · варіант 2", false);
                    LinkedHashMap linkedHashMap3 = t2.d;
                    linkedHashMap3.put("stateCode", new Q0(new int[]{59}, false, 1.0d, -1, 0, 0, 5, null, null, false, new Q0[0]));
                    linkedHashMap3.put("pv", new Q0(new int[0], false, 1.0d, -1, 1, null, null, 0, 36000, true, new Q0[]{new Q0(new int[]{186}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{187}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{188}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{189}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0])}));
                    linkedHashMap3.put("grid", new Q0(new int[]{169}, true, 10.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap3.put("load", new Q0(new int[]{178}, true, 10.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap3.put("battery", new Q0(new int[]{190}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap3.put("soc", new Q0(new int[]{184}, false, 1.0d, -1, 0, 0, 100, 0, 101, false, new Q0[0]));
                    linkedHashMap3.put("gridVoltage", new Q0(new int[]{150}, false, 0.1d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap3.put("gridConnected", new Q0(new int[]{194}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    return t2;
                }
                break;
            case 3387046:
                if (str.equals("p3-0")) {
                    T0 t3 = new T0("p3-0", "3 фази · LV", true);
                    LinkedHashMap linkedHashMap4 = t3.d;
                    linkedHashMap4.put("stateCode", new Q0(new int[]{500}, false, 1.0d, -1, 0, 0, 5, null, null, false, new Q0[0]));
                    linkedHashMap4.put("pv", new Q0(new int[0], false, 1.0d, -1, 1, null, null, 0, 40000, true, new Q0[]{new Q0(new int[]{672}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{673}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{674}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{675}, false, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{727}, false, 1.0d, -1, 5, null, null, null, null, false, new Q0[0]), new Q0(new int[]{728}, false, 1.0d, -1, 6, null, null, null, null, false, new Q0[0]), new Q0(new int[]{729}, false, 1.0d, -1, 7, null, null, null, null, false, new Q0[0]), new Q0(new int[]{730}, false, 1.0d, -1, 8, null, null, null, null, false, new Q0[0])}));
                    linkedHashMap4.put("grid", new Q0(new int[]{625, 690}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap4.put("load", new Q0(new int[]{643, 699}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap4.put("battery", new Q0(new int[]{590}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap4.put("soc", new Q0(new int[]{588}, false, 1.0d, -1, 0, 0, 100, 0, 101, false, new Q0[0]));
                    linkedHashMap4.put("gridVoltage", new Q0(new int[]{598}, false, 0.1d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap4.put("gridConnected", new Q0(new int[]{552}, false, 1.0d, 2, 0, null, null, null, null, false, new Q0[0]));
                    return t3;
                }
                break;
            case 3387047:
                if (str.equals("p3-1")) {
                    T0 t4 = new T0("p3-1", "3 фази · HV", true);
                    LinkedHashMap linkedHashMap5 = t4.d;
                    linkedHashMap5.put("stateCode", new Q0(new int[]{500}, false, 1.0d, -1, 0, 0, 5, null, null, false, new Q0[0]));
                    linkedHashMap5.put("pv", new Q0(new int[0], false, 10.0d, -1, 1, null, null, 0, 160000, true, new Q0[]{new Q0(new int[]{672}, false, 10.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{673}, false, 10.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{674}, false, 10.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{675}, false, 10.0d, -1, 0, null, null, null, null, false, new Q0[0]), new Q0(new int[]{727}, false, 10.0d, -1, 5, null, null, null, null, false, new Q0[0]), new Q0(new int[]{728}, false, 10.0d, -1, 6, null, null, null, null, false, new Q0[0]), new Q0(new int[]{729}, false, 10.0d, -1, 7, null, null, null, null, false, new Q0[0]), new Q0(new int[]{730}, false, 10.0d, -1, 8, null, null, null, null, false, new Q0[0])}));
                    linkedHashMap5.put("grid", new Q0(new int[]{625, 690}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap5.put("load", new Q0(new int[]{643, 699}, true, 1.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap5.put("battery", new Q0(new int[]{590}, true, 10.0d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap5.put("soc", new Q0(new int[]{588}, false, 1.0d, -1, 0, 0, 100, 0, 101, false, new Q0[0]));
                    linkedHashMap5.put("gridVoltage", new Q0(new int[]{598}, false, 0.1d, -1, 0, null, null, null, null, false, new Q0[0]));
                    linkedHashMap5.put("gridConnected", new Q0(new int[]{552}, false, 1.0d, 2, 0, null, null, null, null, false, new Q0[0]));
                    return t4;
                }
                break;
        }
        throw new IllegalArgumentException("Невідомий профіль");
    }

    public static Object h(Map map, HashMap map2, int i, int i2, HashMap map3, HashMap map4) {
        String strValueOf;
        Object obj;
        Double dT;
        long jIntValue;
        double dDoubleValue;
        double d2 = 0;
        int iQ = (int) q(map, "rule", d2);
        ArrayList arrayListX = x(map);
        if (i(map, i, i2) && b(map, map3) && iQ != 0 && !arrayListX.isEmpty()) {
            if (!map.containsKey("sensors")) {
                int size = arrayListX.size();
                int i3 = 0;
                while (i3 < size) {
                    Object obj2 = arrayListX.get(i3);
                    i3++;
                    Integer num = (Integer) obj2;
                    num.getClass();
                    if (!map2.containsKey(num)) {
                    }
                }
            }
            int i4 = 1;
            int i5 = 2;
            if (iQ >= 1 && iQ <= 4) {
                if (map.containsKey("sensors")) {
                    Iterator it = c(map.get("sensors")).iterator();
                    double dDoubleValue2 = 0.0d;
                    boolean z = false;
                    while (it.hasNext()) {
                        Map mapR = r(it.next());
                        if (i(mapR, i, i2) && !x(mapR).isEmpty()) {
                            Iterator it2 = r(mapR.get("enabled_lookup")).keySet().iterator();
                            while (it2.hasNext()) {
                                if (!map3.containsKey((String) it2.next())) {
                                    return null;
                                }
                            }
                            if (b(mapR, map3)) {
                                Double dT2 = t(mapR, map2, mapR.containsKey("signed"));
                                if (dT2 == null) {
                                    return null;
                                }
                                if (mapR.containsKey("multiply")) {
                                    Map mapR2 = r(mapR.get("multiply"));
                                    Double dT3 = t(mapR2, map2, mapR2.containsKey("signed"));
                                    if (dT3 == null) {
                                        return null;
                                    }
                                    dT2 = Double.valueOf(dT3.doubleValue() * dT2.doubleValue());
                                }
                                Double dB = B(mapR, dT2, map3, map4);
                                if (dB == null) {
                                    return null;
                                }
                                Object obj3 = mapR.get("operator");
                                String strValueOf2 = obj3 == null ? "add" : String.valueOf(obj3);
                                int iHashCode = strValueOf2.hashCode();
                                if (iHashCode != -2060248300) {
                                    if (iHashCode != -1331463047) {
                                        if (iHashCode == 653829668 && strValueOf2.equals("multiply")) {
                                            dDoubleValue = dB.doubleValue() * dDoubleValue2;
                                        }
                                        dDoubleValue2 = dDoubleValue;
                                    } else if (strValueOf2.equals("divide")) {
                                        if (dB.doubleValue() == 0.0d) {
                                            return null;
                                        }
                                        dDoubleValue2 /= dB.doubleValue();
                                    }
                                    dDoubleValue = dB.doubleValue() + dDoubleValue2;
                                    dDoubleValue2 = dDoubleValue;
                                } else if (strValueOf2.equals("subtract")) {
                                    dDoubleValue2 -= dB.doubleValue();
                                } else {
                                    dDoubleValue = dB.doubleValue() + dDoubleValue2;
                                    dDoubleValue2 = dDoubleValue;
                                }
                                z = true;
                            } else {
                                continue;
                            }
                        }
                    }
                    dT = z ? Double.valueOf(dDoubleValue2) : null;
                } else {
                    dT = t(map, map2, iQ == 2 || iQ == 4);
                }
                if (dT == null) {
                    return null;
                }
                if (iQ == 1 || iQ == 3) {
                    if (map.containsKey("uint") && dT.doubleValue() < 0.0d) {
                        dT = Double.valueOf(0.0d);
                    }
                    if (map.containsKey("lookup")) {
                        long jLongValue = dT.longValue();
                        List listC = c(map.get("lookup"));
                        if (listC.isEmpty()) {
                            return null;
                        }
                        Iterator it3 = listC.iterator();
                        Object obj4 = null;
                        while (it3.hasNext()) {
                            Map mapR3 = r(it3.next());
                            Object objValueOf = mapR3.get("key");
                            if (mapR3.containsKey("bit")) {
                                Object obj5 = mapR3.get("bit");
                                if (obj5 instanceof Number) {
                                    jIntValue = 1 << ((Number) obj5).intValue();
                                } else {
                                    Iterator it4 = c(obj5).iterator();
                                    long jIntValue2 = 0;
                                    while (it4.hasNext()) {
                                        jIntValue2 |= 1 << ((Number) it4.next()).intValue();
                                    }
                                    jIntValue = jIntValue2;
                                }
                                objValueOf = Long.valueOf(jIntValue);
                            }
                            if ("|".equals(mapR3.get("mode")) && (objValueOf instanceof Number)) {
                                Number number = (Number) objValueOf;
                                if ((number.longValue() & jLongValue) == number.longValue()) {
                                    objValueOf = Long.valueOf(jLongValue);
                                }
                            }
                            if (mapR3.containsKey("default") || "default".equals(objValueOf)) {
                                obj4 = mapR3.get("value");
                            }
                            if ((objValueOf instanceof Number) && ((Number) objValueOf).longValue() == jLongValue) {
                                return mapR3.get("value");
                            }
                            for (Object obj6 : c(objValueOf)) {
                                if ((obj6 instanceof Number) && ((Number) obj6).longValue() == jLongValue) {
                                    return mapR3.get("value");
                                }
                            }
                        }
                        return obj4;
                    }
                } else if (z(map.get("inverted"))) {
                    dT = Double.valueOf(-dT.doubleValue());
                }
                Double dB2 = B(map, dT, map3, map4);
                if (dB2 == null) {
                    return null;
                }
                int iQ2 = (int) q(map, "digits", 6);
                if (iQ2 < 0) {
                    return dB2;
                }
                double dPow = Math.pow(10.0d, iQ2);
                return Double.valueOf(Math.rint(dB2.doubleValue() * dPow) / dPow);
            }
            ArrayList arrayList = new ArrayList();
            StringBuilder sb = new StringBuilder();
            int size2 = arrayListX.size();
            int i6 = 0;
            while (true) {
                if (i6 >= size2) {
                    break;
                }
                Object obj7 = arrayListX.get(i6);
                i6++;
                Integer num2 = (Integer) obj7;
                num2.getClass();
                Integer num3 = (Integer) map2.get(num2);
                int iIntValue = num3.intValue();
                if (iQ == 5) {
                    char c2 = (char) (iIntValue >> 8);
                    char c3 = (char) (iIntValue & 255);
                    if (map.containsKey("reverse_bytes")) {
                        sb.append(c3);
                        sb.append(c2);
                    } else {
                        sb.append(c2);
                        sb.append(c3);
                    }
                } else if (iQ == 6) {
                    arrayList.add("0x" + Integer.toHexString(iIntValue));
                } else if (iQ == 10) {
                    arrayList.add(num3);
                } else if (iQ == 7) {
                    Object obj8 = map.get("delimiter");
                    boolean z2 = obj8 instanceof String;
                    if (z2) {
                        strValueOf = (String) obj8;
                    } else {
                        Object obj9 = r(obj8).get("digit");
                        strValueOf = obj9 == null ? "." : String.valueOf(obj9);
                    }
                    String strValueOf3 = "-";
                    if (!z2 && (obj = r(obj8).get("register")) != null) {
                        strValueOf3 = String.valueOf(obj);
                    }
                    if (sb.length() > 0) {
                        sb.append(strValueOf3);
                    }
                    for (int i7 = 3; i7 >= 0; i7--) {
                        if (i7 < 3) {
                            sb.append(strValueOf);
                        }
                        int i8 = (iIntValue >> (i7 * 4)) & 15;
                        sb.append(map.containsKey("hex") ? Integer.toHexString(i8) : Integer.toString(i8));
                    }
                }
                i4 = 1;
                i5 = 2;
            }
            if (iQ == 5) {
                return sb.toString();
            }
            if (iQ == 6 || iQ == 10) {
                return arrayList;
            }
            if (iQ == 7) {
                String string = sb.toString();
                if (map.get("remove") instanceof String) {
                    string = string.replace((String) map.get("remove"), "");
                }
                return string.toUpperCase(Locale.ROOT);
            }
            if (iQ != 8) {
                if (iQ != 9) {
                    return null;
                }
                boolean zContainsKey = map.containsKey("hex");
                int iQ3 = (int) q(map, zContainsKey ? "hex" : "dec", zContainsKey ? 256 : 100);
                if (iQ3 == 0) {
                    iQ3 = zContainsKey ? 256 : 100;
                }
                if (arrayListX.size() == i4) {
                    int iIntValue2 = ((Integer) map2.get(arrayListX.get(0))).intValue();
                    return String.format(Locale.ROOT, zContainsKey ? "%02x:%02x" : "%02d:%02d", Integer.valueOf(iIntValue2 / iQ3), Integer.valueOf(iIntValue2 % iQ3));
                }
                boolean z3 = zContainsKey;
                for (int i9 = 0; i9 < arrayListX.size(); i9++) {
                    int iIntValue3 = ((Integer) map2.get(arrayListX.get(i9))).intValue();
                    if (iIntValue3 >= iQ3) {
                        int iQ4 = iIntValue3 - ((int) q(map, "offset", d2));
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append(iQ4 / iQ3);
                        sb2.append(iQ4 % iQ3);
                        iIntValue3 = Integer.parseInt(sb2.toString());
                        z3 = false;
                    }
                    sb.append(String.format(Locale.ROOT, z3 ? "%02x" : "%02d", Integer.valueOf(iIntValue3)));
                    if (i9 == 0 || (i9 == i4 && arrayListX.size() > i5)) {
                        sb.append(':');
                    }
                }
                return sb.toString();
            }
            ArrayList arrayList2 = new ArrayList();
            int size3 = arrayListX.size();
            int i10 = 0;
            while (i10 < size3) {
                Object obj10 = arrayListX.get(i10);
                i10++;
                Integer num4 = (Integer) obj10;
                num4.getClass();
                Integer numValueOf = (Integer) map2.get(num4);
                int iIntValue4 = numValueOf.intValue();
                if (arrayListX.size() == 3) {
                    arrayList2.add(Integer.valueOf(iIntValue4 >> 8));
                    numValueOf = Integer.valueOf(iIntValue4 & 255);
                }
                arrayList2.add(numValueOf);
            }
            if (arrayList2.size() != 6) {
                return null;
            }
            return arrayList2.get(0) + "/" + arrayList2.get(i4) + "/" + arrayList2.get(i5) + " " + arrayList2.get(3) + ":" + arrayList2.get(4) + ":" + arrayList2.get(5);
        }
        return null;
    }

    public static boolean i(Map map, int i, int i2) {
        return !map.containsKey("disabled") && q(map, "l", 1.0d) <= ((double) i) && q(map, "mppt", 0.0d) <= ((double) i2);
    }

    public static boolean j(String str) {
        return str != null && str.length() <= 120 && str.matches("[a-z0-9_]*");
    }

    /* JADX WARN: Code duplicated, block: B:132:0x0149  */
    public static R0 k(int[] iArr, String str) throws U0 {
        String str2;
        int i;
        int i2;
        int i3;
        int[] iArr2;
        int i4;
        if (iArr.length != 23) {
            throw new U0("Неповна відповідь ідентифікації");
        }
        int i5 = iArr[0];
        if (i5 == 3 || i5 == 768 || i5 == 259 || i5 == 260) {
            str2 = "p1-0";
        } else if (i5 == 5 || i5 == 1280) {
            str2 = "p3-0";
        } else {
            str2 = (i5 == 6 || i5 == 7 || i5 == 1536 || i5 == 8 || i5 == 1537) ? "p3-1" : null;
        }
        String str3 = "auto".equals(str) ? str2 : str;
        if (str3 == null) {
            throw new U0("Зв’язок є. Тип пристрою не розпізнано. Обери сумісний профіль вручну.");
        }
        boolean zStartsWith = str3.startsWith("p3");
        boolean zEquals = "auto".equals(str);
        int i6 = zStartsWith ? 3 : 1;
        int i7 = iArr[zStartsWith ? (char) 22 : (char) 18];
        int i8 = (i7 >> 8) & 15;
        int i9 = i7 & 15;
        int i10 = i9 == 1 ? 1 : (i9 == 2 || i9 == 3) ? 3 : 0;
        if (str2 != null && str2.startsWith("p3") != zStartsWith) {
            throw new U0("Фазність не відповідає профілю");
        }
        String str4 = str3;
        long j = ((((long) iArr[17]) & 65535) << 16) | (((long) iArr[16]) & 65535);
        int i11 = iArr[8];
        boolean z = i5 == 3 || i5 == 768;
        boolean z2 = z && j >= 10 && j <= 180000 && (i11 == 0 || i11 == 1 || i11 == 2 || i11 == 8);
        if (!zStartsWith && i10 != 1 && i11 == 3 && z) {
            throw new U0("Фазність не відповідає профілю");
        }
        if (!zStartsWith && i10 != 1 && z2) {
            i10 = 1;
        }
        if (i10 != 0 && i10 != i6) {
            throw new U0("Фазність не відповідає профілю");
        }
        if (i10 != 0) {
            i = i10;
        } else {
            if (zEquals && (!"p1-0".equals(str2) || ((i4 = iArr[8]) != 1 && i4 != 2 && i4 != 8))) {
                if (zStartsWith && "p3-0".equals(str2) && i7 == 65535) {
                    throw new U0("Зв’язок є. Тип пристрою вказує на три фази · LV. Звір із моделлю та підтвердь профіль.");
                }
                throw new U0(zStartsWith ? "Зв’язок є. Уточни профіль інвертора. Тип пристрою вказує на три фази." : "Зв’язок є. Уточни профіль інвертора. Тип пристрою вказує на одну фазу.");
            }
            i = i6;
        }
        if (i8 < 1) {
            i8 = 0;
        } else if (i8 > (zStartsWith ? 8 : 4)) {
            i8 = 0;
        }
        if ("p1-0".equals(str2) && i == 1) {
            if (j == 100000 || j == 120000) {
                i2 = 3;
            } else {
                i2 = 3;
                if (i5 == 3 && iArr[2] == 769 && iArr[18] == 769 && i8 == 3 && j >= 90000 && j <= 180000) {
                }
            }
            str2 = "p1-1";
        } else {
            i2 = 3;
        }
        int i12 = zStartsWith ? 20 : 16;
        double d2 = (((((long) iArr[i12 + 1]) & 65535) << 16) | (((long) iArr[i12]) & 65535)) * 0.1d;
        Double dValueOf = (d2 < 1.0d || d2 > ((double) (zStartsWith ? "p3-1".equals(str4) ? 80000 : 24000 : 18000))) ? null : Double.valueOf(d2);
        StringBuilder sb = new StringBuilder();
        int i13 = i2;
        while (i13 <= 7) {
            int i14 = i8;
            int[] iArr3 = {8, 0};
            for (int i15 = 0; i15 < 2; i15++) {
                char c2 = (char) ((iArr[i13] >> iArr3[i15]) & 255);
                if (c2 >= ' ' && c2 < 127) {
                    sb.append(c2);
                }
            }
            i13++;
            i8 = i14;
        }
        String strA = AbstractC0030p.a(iArr);
        if (str2 != null && str2.startsWith("p1") && (iArr2 = (int[]) AbstractC0030p.f74a.get(strA)) != null && iArr2[0] == 1) {
            str2 = "p1-2";
        }
        String str5 = str2;
        int[] iArr4 = (int[]) AbstractC0030p.f74a.get(strA);
        if (iArr4 != null && (i3 = iArr4[2]) > 0) {
            dValueOf = Double.valueOf(i3);
        }
        return new R0(str5, sb.toString().trim(), i, i8, dValueOf);
    }

    public static String l(Socket socket, String str, int i, int i2, int i3, long j, Set set, BooleanSupplier booleanSupplier) {
        Socket socket2;
        set.add(socket);
        long jMin = Math.min(j, TimeUnit.MILLISECONDS.toNanos(i3 + i2) + System.nanoTime());
        try {
            try {
                try {
                    if (booleanSupplier.getAsBoolean()) {
                        set.remove(socket);
                        socket.close();
                        return "";
                    }
                    socket.connect(new InetSocketAddress(str, i), i2);
                    socket2 = socket;
                    try {
                        L l = new L(socket2.getInputStream(), jMin, booleanSupplier, socket2);
                        for (int i4 = 0; i4 < 8 && !booleanSupplier.getAsBoolean() && System.nanoTime() < jMin; i4++) {
                            String strY = y(u(l));
                            if (!strY.isEmpty()) {
                                set.remove(socket2);
                                try {
                                    socket2.close();
                                } catch (IOException unused) {
                                }
                                return strY;
                            }
                        }
                        set.remove(socket2);
                        socket2.close();
                        return "";
                    } catch (IOException | SecurityException unused2) {
                        set.remove(socket2);
                        socket2.close();
                        return "";
                    } catch (Throwable th) {
                        th = th;
                    }
                } catch (IOException unused3) {
                    return "";
                }
            } catch (Throwable th2) {
                th = th2;
                socket2 = socket;
            }
        } catch (IOException | SecurityException unused4) {
            socket2 = socket;
        }
        Throwable th3 = th;
        set.remove(socket2);
        try {
            socket2.close();
            throw th3;
        } catch (IOException unused5) {
            throw th3;
        }
    }

    public static long m(byte[] bArr) {
        long j = 0;
        for (int i = 0; i < 4; i++) {
            j |= ((long) (bArr[7 + i] & 255)) << (i * 8);
        }
        return j;
    }

    public static void n(int i, long j, byte[] bArr) {
        for (int i2 = 0; i2 < 4; i2++) {
            bArr[i + i2] = (byte) (j >>> (i2 * 8));
        }
    }

    public static LinkedHashMap o(Object... objArr) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (int i = 0; i < objArr.length; i += 2) {
            linkedHashMap.put((String) objArr[i], objArr[i + 1]);
        }
        return linkedHashMap;
    }

    public static boolean p(int i, long j, byte[] bArr) {
        return bArr.length >= 27 && (bArr[3] & 255) == 16 && (bArr[4] & 255) == 21 && (bArr[5] & 255) == (i & 255) && m(bArr) == j;
    }

    public static double q(Map map, String str, double d2) {
        Object obj = map.get(str);
        return obj instanceof Number ? ((Number) obj).doubleValue() : d2;
    }

    public static Map r(Object obj) {
        return obj instanceof Map ? (Map) obj : Collections.EMPTY_MAP;
    }

    public static String[] s(String str, String str2) {
        if (!C0000a.c(str2)) {
            return null;
        }
        String[] strArrSplit = str.replace("\u0000", "").trim().split(",", -1);
        if (strArrSplit.length < 3) {
            return null;
        }
        String strTrim = strArrSplit[2].trim();
        if (!strTrim.matches("[0-9]{1,10}")) {
            return null;
        }
        try {
            long j = Long.parseLong(strTrim);
            if (j <= 0 || j > 4294967295L) {
                return null;
            }
            return new String[]{str2, Long.toString(j)};
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    public static Double t(Map map, HashMap map2, boolean z) {
        ArrayList arrayListX = x(map);
        if (!arrayListX.isEmpty()) {
            int size = arrayListX.size();
            int i = 0;
            int i2 = 0;
            long jQ = 0;
            while (i2 < size) {
                Object obj = arrayListX.get(i2);
                i2++;
                Integer num = (Integer) obj;
                num.getClass();
                Integer num2 = (Integer) map2.get(num);
                if (num2 != null) {
                    jQ |= (num2.longValue() & 65535) << i;
                    i += 16;
                }
            }
            if (z && i < 64) {
                long j = 1 << (i - 1);
                if ((jQ & j) != 0) {
                    jQ = z(map.get("magnitude")) ? -(jQ & (j - 1)) : jQ - (1 << i);
                }
            }
            Map mapR = r(map.get("range"));
            double dQ = jQ;
            if (dQ < q(mapR, "min", -1.7976931348623157E308d) || dQ > q(mapR, "max", Double.MAX_VALUE)) {
                return null;
            }
            if (!z) {
                if (map.get("mask") instanceof Number) {
                    jQ &= ((Number) map.get("mask")).longValue();
                }
                if (map.containsKey("bit")) {
                    jQ = (jQ >> ((int) q(map, "bit", 0))) & 1;
                }
                if (map.get("bitmask") instanceof Number) {
                    long jLongValue = ((Number) map.get("bitmask")).longValue();
                    jQ = jLongValue != 0 ? (jQ & jLongValue) / jLongValue : 0L;
                }
                dQ = jQ;
            }
            if (z || !map.containsKey("lookup")) {
                dQ = (dQ - q(map, "offset", 0.0d)) * q(map, "scale", 1.0d);
                if (map.get("divide") instanceof Number) {
                    dQ = Math.floor(dQ / q(map, "divide", 1.0d));
                }
            }
            return Double.valueOf(dQ);
        }
        return null;
    }

    public static byte[] u(InputStream inputStream) throws IOException {
        int i;
        int i2 = 0;
        do {
            i = inputStream.read();
            if (i < 0) {
                throw new IOException("Logger closed connection");
            }
            i2++;
            if (i2 > 4096) {
                throw new IOException("V5 frame start not found");
            }
        } while (i != 165);
        int i3 = inputStream.read();
        int i4 = inputStream.read();
        if (i3 < 0 || i4 < 0) {
            throw new IOException("Truncated V5 header");
        }
        int i5 = (i4 << 8) | i3;
        if (i5 < 1 || i5 > 1024) {
            throw new IOException("Invalid V5 payload length");
        }
        int i6 = i5 + 13;
        byte[] bArr = new byte[i6];
        bArr[0] = -91;
        bArr[1] = (byte) i3;
        bArr[2] = (byte) i4;
        int i7 = 3;
        while (i7 < i6) {
            int i8 = inputStream.read(bArr, i7, i6 - i7);
            if (i8 < 0) {
                throw new IOException("Truncated V5 frame");
            }
            i7 += i8;
        }
        if (bArr[i5 + 12] == 21 && (bArr[i5 + 11] & 255) == d(bArr)) {
            return bArr;
        }
        throw new IOException("V5 checksum mismatch");
    }

    public static int[] v(b1 b1Var, int i, int i2, int i3) throws IOException {
        DataInputStream dataInputStream = new DataInputStream(b1Var);
        for (int i4 = 0; i4 < 16; i4++) {
            int unsignedShort = dataInputStream.readUnsignedShort();
            int unsignedShort2 = dataInputStream.readUnsignedShort();
            int unsignedShort3 = dataInputStream.readUnsignedShort();
            int unsignedByte = dataInputStream.readUnsignedByte();
            if (unsignedShort2 != 0 || unsignedShort3 < 2 || unsignedShort3 > 254) {
                throw new IOException("Invalid Modbus TCP header");
            }
            int i5 = unsignedShort3 - 1;
            byte[] bArr = new byte[i5];
            dataInputStream.readFully(bArr);
            if (unsignedShort == i) {
                if (unsignedByte != i2) {
                    throw new IOException("Wrong Modbus unit");
                }
                int i6 = bArr[0] & 255;
                if (i6 == 131 && i5 == 2) {
                    throw new c1(bArr[1] & 255);
                }
                if (i6 == 3) {
                    int i7 = i3 * 2;
                    if (i5 == i7 + 2 && (bArr[1] & 255) == i7) {
                        int[] iArr = new int[i3];
                        for (int i8 = 0; i8 < i3; i8++) {
                            iArr[i8] = A(bArr, (i8 * 2) + 2);
                        }
                        return iArr;
                    }
                }
                throw new IOException("Invalid FC03 response");
            }
        }
        throw new IOException("No matching Modbus TCP response");
    }

    public static int[] w(byte[] bArr, long j, int i, int i2, int i3) throws IOException {
        int i4;
        if (bArr.length >= 30) {
            if ((bArr[0] & 255) == 165 && bArr.length == ((bArr[1] & 255) | ((bArr[2] & 255) << 8)) + 13 && bArr[bArr.length - 1] == 21 && d(bArr) == (bArr[bArr.length - 2] & 255)) {
                if (!p(i, j, bArr) || bArr[11] != 2) {
                    throw new IOException("Unexpected logger response");
                }
                if ((bArr[25] & 255) != i2) {
                    throw new IOException("Wrong Modbus device address");
                }
                int i5 = bArr[26] & 255;
                if (i5 == 131) {
                    if ((bArr.length == 32 || (bArr.length == 34 && bArr[30] == 0 && bArr[31] == 0)) && f(bArr, 25, 3) == ((bArr[28] & 255) | ((bArr[29] & 255) << 8))) {
                        throw new c1(bArr[27] & 255);
                    }
                    throw new IOException("Invalid Modbus exception CRC");
                }
                if (i5 != 3 || (bArr[27] & 255) != (i4 = i3 * 2)) {
                    throw new IOException("Unexpected Modbus register count");
                }
                int i6 = i4 + 5;
                int length = bArr.length - 27;
                if (length != i6 && (length != i4 + 7 || bArr[bArr.length - 4] != 0 || bArr[bArr.length - 3] != 0)) {
                    throw new IOException("Invalid Modbus frame length");
                }
                if (f(bArr, 25, i4 + 3) != ((bArr[i4 + 28] & 255) | ((bArr[i4 + 29] & 255) << 8))) {
                    throw new IOException("Modbus CRC mismatch");
                }
                int[] iArr = new int[i3];
                for (int i7 = 0; i7 < i3; i7++) {
                    iArr[i7] = A(bArr, (i7 * 2) + 28);
                }
                return iArr;
            }
        }
        throw new IOException("Invalid V5 frame");
    }

    public static ArrayList x(Map map) {
        ArrayList arrayList = new ArrayList();
        Iterator it = c(map.get("registers")).iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((Number) it.next()).intValue()));
        }
        return arrayList;
    }

    public static String y(byte[] bArr) {
        if (bArr.length < 27 || bArr.length > 1037) {
            return "";
        }
        if ((bArr[0] & 255) != 165 || bArr.length != ((bArr[1] & 255) | ((bArr[2] & 255) << 8)) + 13 || (bArr[3] & 255) != 16 || (bArr[4] & 255) != 21 || bArr[11] != 2 || bArr[bArr.length - 1] != 21 || (bArr[bArr.length - 2] & 255) != d(bArr)) {
            return "";
        }
        long j = 0;
        for (int i = 0; i < 4; i++) {
            j |= ((long) (bArr[i + 7] & 255)) << (i * 8);
        }
        return j == 0 ? "" : Long.toString(j);
    }

    public static boolean z(Object obj) {
        if (obj == null || Boolean.FALSE.equals(obj)) {
            return false;
        }
        return ((obj instanceof Number) && ((Number) obj).doubleValue() == 0.0d) ? false : true;
    }
}
