package androidx.datastore.preferences.protobuf;

import com.honeyspace.common.constants.ParserConstants;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public abstract class t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final g1 f1851a = new g1();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final h1 f1852b = new h1();

    public static void a(byte b3, byte b10, byte b11, byte b12, char[] cArr, int i6) throws d0 {
        if (!e(b10)) {
            if ((((b10 + 112) + (b3 << 28)) >> 30) == 0 && !e(b11) && !e(b12)) {
                int i10 = ((b3 & 7) << 18) | ((b10 & 63) << 12) | ((b11 & 63) << 6) | (b12 & 63);
                cArr[i6] = (char) ((i10 >>> 10) + 55232);
                cArr[i6 + 1] = (char) ((i10 & 1023) + 56320);
                return;
            }
        }
        throw d0.a();
    }

    public static void b(byte b3, byte b10, byte b11, char[] cArr, int i6) throws d0 {
        if (e(b10) || ((b3 == -32 && b10 < -96) || ((b3 == -19 && b10 >= -96) || e(b11)))) {
            throw d0.a();
        }
        cArr[i6] = (char) (((b3 & 15) << 12) | ((b10 & 63) << 6) | (b11 & 63));
    }

    public static final String c(String str) {
        StringBuilder sb2 = new StringBuilder();
        for (int i6 = 0; i6 < str.length(); i6++) {
            char cCharAt = str.charAt(i6);
            if (Character.isUpperCase(cCharAt)) {
                sb2.append("_");
            }
            sb2.append(Character.toLowerCase(cCharAt));
        }
        return sb2.toString();
    }

    public static String d(h hVar) {
        StringBuilder sb2 = new StringBuilder(hVar.size());
        for (int i6 = 0; i6 < hVar.size(); i6++) {
            byte bS = hVar.s(i6);
            if (bS == 34) {
                sb2.append("\\\"");
            } else if (bS == 39) {
                sb2.append("\\'");
            } else if (bS != 92) {
                switch (bS) {
                    case 7:
                        sb2.append("\\a");
                        break;
                    case 8:
                        sb2.append("\\b");
                        break;
                    case 9:
                        sb2.append("\\t");
                        break;
                    case 10:
                        sb2.append("\\n");
                        break;
                    case 11:
                        sb2.append("\\v");
                        break;
                    case 12:
                        sb2.append("\\f");
                        break;
                    case 13:
                        sb2.append("\\r");
                        break;
                    default:
                        if (bS < 32 || bS > 126) {
                            sb2.append('\\');
                            sb2.append((char) (((bS >>> 6) & 3) + 48));
                            sb2.append((char) (((bS >>> 3) & 7) + 48));
                            sb2.append((char) ((bS & 7) + 48));
                        } else {
                            sb2.append((char) bS);
                        }
                        break;
                }
            } else {
                sb2.append("\\\\");
            }
        }
        return sb2.toString();
    }

    public static boolean e(byte b3) {
        return b3 > -65;
    }

    public static final void f(StringBuilder sb2, int i6, String str, Object obj) {
        if (obj instanceof List) {
            Iterator it = ((List) obj).iterator();
            while (it.hasNext()) {
                f(sb2, i6, str, it.next());
            }
            return;
        }
        if (obj instanceof Map) {
            Iterator it2 = ((Map) obj).entrySet().iterator();
            while (it2.hasNext()) {
                f(sb2, i6, str, (Map.Entry) it2.next());
            }
            return;
        }
        sb2.append('\n');
        int i10 = 0;
        for (int i11 = 0; i11 < i6; i11++) {
            sb2.append(' ');
        }
        sb2.append(str);
        if (obj instanceof String) {
            sb2.append(": \"");
            i iVar = h.f1785h;
            sb2.append(d(new i(((String) obj).getBytes(b0.f1730a))));
            sb2.append('\"');
            return;
        }
        if (obj instanceof h) {
            sb2.append(": \"");
            sb2.append(d((h) obj));
            sb2.append('\"');
            return;
        }
        if (obj instanceof z) {
            sb2.append(" {");
            g((z) obj, sb2, i6 + 2);
            sb2.append(ParserConstants.NEW_LINE);
            while (i10 < i6) {
                sb2.append(' ');
                i10++;
            }
            sb2.append("}");
            return;
        }
        if (!(obj instanceof Map.Entry)) {
            sb2.append(": ");
            sb2.append(obj.toString());
            return;
        }
        sb2.append(" {");
        Map.Entry entry = (Map.Entry) obj;
        int i12 = i6 + 2;
        f(sb2, i12, "key", entry.getKey());
        f(sb2, i12, "value", entry.getValue());
        sb2.append(ParserConstants.NEW_LINE);
        while (i10 < i6) {
            sb2.append(' ');
            i10++;
        }
        sb2.append("}");
    }

    /* JADX WARN: Code duplicated, block: B:83:0x0208  */
    /* JADX WARN: Code duplicated, block: B:84:0x020a  */
    public static void g(b bVar, StringBuilder sb2, int i6) {
        boolean zEquals;
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        TreeSet<String> treeSet = new TreeSet();
        for (Method method : bVar.getClass().getDeclaredMethods()) {
            map2.put(method.getName(), method);
            if (method.getParameterTypes().length == 0) {
                map.put(method.getName(), method);
                if (method.getName().startsWith("get")) {
                    treeSet.add(method.getName());
                }
            }
        }
        for (String str : treeSet) {
            String strReplaceFirst = str.replaceFirst("get", "");
            boolean zBooleanValue = true;
            if (strReplaceFirst.endsWith("List") && !strReplaceFirst.endsWith("OrBuilderList") && !strReplaceFirst.equals("List")) {
                String str2 = strReplaceFirst.substring(0, 1).toLowerCase() + strReplaceFirst.substring(1, strReplaceFirst.length() - 4);
                Method method2 = (Method) map.get(str);
                if (method2 != null && method2.getReturnType().equals(List.class)) {
                    f(sb2, i6, c(str2), z.f(bVar, method2, new Object[0]));
                }
            }
            if (strReplaceFirst.endsWith("Map") && !strReplaceFirst.equals("Map")) {
                String str3 = strReplaceFirst.substring(0, 1).toLowerCase() + strReplaceFirst.substring(1, strReplaceFirst.length() - 3);
                Method method3 = (Method) map.get(str);
                if (method3 != null && method3.getReturnType().equals(Map.class) && !method3.isAnnotationPresent(Deprecated.class) && Modifier.isPublic(method3.getModifiers())) {
                    f(sb2, i6, c(str3), z.f(bVar, method3, new Object[0]));
                }
            }
            if (((Method) map2.get("set".concat(strReplaceFirst))) != null) {
                if (strReplaceFirst.endsWith("Bytes")) {
                    if (map.containsKey("get" + strReplaceFirst.substring(0, strReplaceFirst.length() - 5))) {
                    }
                }
                String str4 = strReplaceFirst.substring(0, 1).toLowerCase() + strReplaceFirst.substring(1);
                Method method4 = (Method) map.get("get".concat(strReplaceFirst));
                Method method5 = (Method) map.get("has".concat(strReplaceFirst));
                if (method4 != null) {
                    Object objF = z.f(bVar, method4, new Object[0]);
                    if (method5 == null) {
                        if (objF instanceof Boolean) {
                            zEquals = !((Boolean) objF).booleanValue();
                        } else if (objF instanceof Integer) {
                            if (((Integer) objF).intValue() == 0) {
                                zEquals = true;
                            } else {
                                zEquals = false;
                            }
                        } else if (objF instanceof Float) {
                            if (((Float) objF).floatValue() == 0.0f) {
                                zEquals = true;
                            } else {
                                zEquals = false;
                            }
                        } else if (objF instanceof Double) {
                            if (((Double) objF).doubleValue() == 0.0d) {
                                zEquals = true;
                            } else {
                                zEquals = false;
                            }
                        } else if (objF instanceof String) {
                            zEquals = objF.equals("");
                        } else if (objF instanceof h) {
                            zEquals = objF.equals(h.f1785h);
                        } else if (!(objF instanceof b) ? !((objF instanceof Enum) && ((Enum) objF).ordinal() == 0) : objF != ((z) ((z) ((b) objF)).d(y.GET_DEFAULT_INSTANCE))) {
                            zEquals = false;
                        } else {
                            zEquals = true;
                        }
                        if (zEquals) {
                            zBooleanValue = false;
                        }
                    } else {
                        zBooleanValue = ((Boolean) z.f(bVar, method5, new Object[0])).booleanValue();
                    }
                    if (zBooleanValue) {
                        f(sb2, i6, c(str4), objF);
                    }
                }
            }
        }
        l1 l1Var = ((z) bVar).unknownFields;
        if (l1Var != null) {
            for (int i10 = 0; i10 < l1Var.f1817a; i10++) {
                f(sb2, i6, String.valueOf(l1Var.f1818b[i10] >>> 3), l1Var.f1819c[i10]);
            }
        }
    }

    public abstract void h(byte[] bArr, int i6, int i10);
}
