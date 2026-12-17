package a;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/* JADX INFO: renamed from: a.g, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0012g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map f48a;
    public final String b;
    public final String c;
    public final String d;
    public final String e;
    public final Set f;
    public final int g;
    public final long h;
    public final boolean i;
    public final boolean j;

    public C0012g(Map map, int i, int i2) {
        boolean z = false;
        if ("pv_power_sensor".equals(map.get("key")) && map.containsKey("sensors")) {
            List listC = AbstractC0028o.c(map.get("sensors"));
            LinkedHashMap linkedHashMap = new LinkedHashMap(map);
            linkedHashMap.put("sensors", new ArrayList(listC.subList(0, Math.min(Math.max(0, i2), listC.size()))));
            map = linkedHashMap;
        }
        this.f48a = map;
        Object obj = map.get("key");
        String strValueOf = obj == null ? "" : String.valueOf(obj);
        this.b = strValueOf;
        Object obj2 = map.get("name");
        this.c = obj2 == null ? strValueOf : String.valueOf(obj2);
        Object obj3 = map.get("group");
        this.d = obj3 == null ? "" : String.valueOf(obj3);
        Object obj4 = map.get("unit_of_measurement");
        String strValueOf2 = obj4 != null ? String.valueOf(obj4) : "";
        Object obj5 = map.get("uom");
        this.e = obj5 != null ? String.valueOf(obj5) : strValueOf2;
        this.j = strValueOf.matches("program_[1-6]_charging_select");
        double d = 0;
        this.g = (int) AbstractC0028o.q(map, "pack", d);
        long jMax = ((long) Math.max(6, Math.min(86400, (int) AbstractC0028o.q(map, "update_interval", 60)))) * 1000;
        if (strValueOf.contains("temperature")) {
            jMax = 30000;
        } else if (strValueOf.startsWith("today_") || strValueOf.equals("date_time_datetime")) {
            jMax = 60000;
        } else if (strValueOf.startsWith("total_") || strValueOf.startsWith("month_") || strValueOf.equals("io_mode_select")) {
            jMax = 300000;
        } else if (strValueOf.startsWith("program_") || strValueOf.equals("time_of_use_select") || strValueOf.equals("battery_capacity_number") || strValueOf.equals("battery_shutdown_soc_number") || strValueOf.equals("battery_control_mode_select") || strValueOf.equals("battery_operation_mode_select")) {
            jMax = 900000;
        } else if (strValueOf.matches("pv[1-8]_(current|voltage)_sensor")) {
            jMax = 10000;
        } else if (strValueOf.endsWith("_power_sensor") || strValueOf.endsWith("_voltage_sensor") || strValueOf.endsWith("_current_sensor") || strValueOf.endsWith("_frequency_sensor") || strValueOf.equals("battery_sensor")) {
            jMax = 0;
        }
        this.h = jMax;
        TreeSet treeSet = new TreeSet();
        if (map.containsKey("sensors")) {
            Iterator it = AbstractC0028o.c(map.get("sensors")).iterator();
            while (it.hasNext()) {
                Map mapR = AbstractC0028o.r(it.next());
                if (AbstractC0028o.i(mapR, i, i2)) {
                    treeSet.addAll(AbstractC0028o.x(mapR));
                    treeSet.addAll(AbstractC0028o.x(AbstractC0028o.r(mapR.get("multiply"))));
                }
            }
        } else {
            treeSet.addAll(AbstractC0028o.x(map));
        }
        this.f = Collections.unmodifiableSet(treeSet);
        int iQ = (int) AbstractC0028o.q(map, "rule", d);
        if ((i2 > 0 || (!"PV".equals(this.d) && !"pv_power_sensor".equals(this.b))) && AbstractC0028o.j(this.b) && !this.b.isEmpty() && AbstractC0028o.i(map, i, i2)) {
            Object obj6 = map.get("code");
            if ((obj6 instanceof Number ? ((Number) obj6).intValue() : (int) AbstractC0028o.q(AbstractC0028o.r(obj6), "read", 3)) == 3 && iQ >= 1 && iQ <= 10 && !treeSet.isEmpty() && treeSet.stream().allMatch(new C0010f(0))) {
                z = true;
            }
        }
        this.i = z;
    }
}
