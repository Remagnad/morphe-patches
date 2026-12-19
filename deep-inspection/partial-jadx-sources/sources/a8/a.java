package a8;

import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.text.ParseException;
import java.text.ParsePosition;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final TimeZone f261a = TimeZone.getTimeZone("UTC");

    public static boolean a(String str, int i6, char c3) {
        return i6 < str.length() && str.charAt(i6) == c3;
    }

    /* JADX WARN: Code duplicated, block: B:59:0x00e5 A[Catch: IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, TRY_LEAVE, TryCatch #0 {IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, blocks: (B:3:0x0004, B:5:0x0016, B:6:0x0018, B:8:0x0024, B:9:0x0026, B:11:0x0036, B:13:0x003c, B:17:0x0054, B:19:0x0064, B:20:0x0066, B:22:0x0072, B:23:0x0074, B:25:0x007a, B:29:0x0084, B:34:0x0094, B:36:0x009c, B:37:0x00a0, B:39:0x00a6, B:44:0x00b3, B:46:0x00bd, B:57:0x00df, B:59:0x00e5, B:86:0x019a, B:86:0x019a, B:86:0x019a, B:68:0x00fa, B:68:0x00fa, B:68:0x00fa, B:69:0x0115, B:69:0x0115, B:69:0x0115, B:70:0x0116, B:70:0x0116, B:70:0x0116, B:74:0x0132, B:74:0x0132, B:74:0x0132, B:76:0x013f, B:76:0x013f, B:76:0x013f, B:79:0x0148, B:79:0x0148, B:79:0x0148, B:81:0x0167, B:81:0x0167, B:81:0x0167, B:84:0x0177, B:84:0x0177, B:84:0x0177, B:85:0x0199, B:85:0x0199, B:85:0x0199, B:73:0x0121, B:73:0x0121, B:73:0x0121, B:88:0x01ca, B:88:0x01ca, B:88:0x01ca, B:89:0x01d1, B:89:0x01d1, B:89:0x01d1, B:50:0x00cd, B:51:0x00d0, B:45:0x00b8), top: B:101:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:62:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:64:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:72:0x0120  */
    /* JADX WARN: Code duplicated, block: B:73:0x0121 A[Catch: IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, TryCatch #0 {IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, blocks: (B:3:0x0004, B:5:0x0016, B:6:0x0018, B:8:0x0024, B:9:0x0026, B:11:0x0036, B:13:0x003c, B:17:0x0054, B:19:0x0064, B:20:0x0066, B:22:0x0072, B:23:0x0074, B:25:0x007a, B:29:0x0084, B:34:0x0094, B:36:0x009c, B:37:0x00a0, B:39:0x00a6, B:44:0x00b3, B:46:0x00bd, B:57:0x00df, B:59:0x00e5, B:86:0x019a, B:86:0x019a, B:86:0x019a, B:68:0x00fa, B:68:0x00fa, B:68:0x00fa, B:69:0x0115, B:69:0x0115, B:69:0x0115, B:70:0x0116, B:70:0x0116, B:70:0x0116, B:74:0x0132, B:74:0x0132, B:74:0x0132, B:76:0x013f, B:76:0x013f, B:76:0x013f, B:79:0x0148, B:79:0x0148, B:79:0x0148, B:81:0x0167, B:81:0x0167, B:81:0x0167, B:84:0x0177, B:84:0x0177, B:84:0x0177, B:85:0x0199, B:85:0x0199, B:85:0x0199, B:73:0x0121, B:73:0x0121, B:73:0x0121, B:88:0x01ca, B:88:0x01ca, B:88:0x01ca, B:89:0x01d1, B:89:0x01d1, B:89:0x01d1, B:50:0x00cd, B:51:0x00d0, B:45:0x00b8), top: B:101:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:88:0x01ca A[Catch: IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, TryCatch #0 {IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException -> 0x01d2, blocks: (B:3:0x0004, B:5:0x0016, B:6:0x0018, B:8:0x0024, B:9:0x0026, B:11:0x0036, B:13:0x003c, B:17:0x0054, B:19:0x0064, B:20:0x0066, B:22:0x0072, B:23:0x0074, B:25:0x007a, B:29:0x0084, B:34:0x0094, B:36:0x009c, B:37:0x00a0, B:39:0x00a6, B:44:0x00b3, B:46:0x00bd, B:57:0x00df, B:59:0x00e5, B:86:0x019a, B:86:0x019a, B:86:0x019a, B:68:0x00fa, B:68:0x00fa, B:68:0x00fa, B:69:0x0115, B:69:0x0115, B:69:0x0115, B:70:0x0116, B:70:0x0116, B:70:0x0116, B:74:0x0132, B:74:0x0132, B:74:0x0132, B:76:0x013f, B:76:0x013f, B:76:0x013f, B:79:0x0148, B:79:0x0148, B:79:0x0148, B:81:0x0167, B:81:0x0167, B:81:0x0167, B:84:0x0177, B:84:0x0177, B:84:0x0177, B:85:0x0199, B:85:0x0199, B:85:0x0199, B:73:0x0121, B:73:0x0121, B:73:0x0121, B:88:0x01ca, B:88:0x01ca, B:88:0x01ca, B:89:0x01d1, B:89:0x01d1, B:89:0x01d1, B:50:0x00cd, B:51:0x00d0, B:45:0x00b8), top: B:101:0x0004 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:73:0x0121, please report this as an issue */
    public static Date b(String str, ParsePosition parsePosition) throws ParseException {
        String str2;
        int i6;
        int iC;
        int i10;
        int iC2;
        int iC3;
        int iC4;
        char cCharAt;
        TimeZone timeZone;
        String strSubstring;
        int length;
        String str3;
        String id2;
        char cCharAt2;
        try {
            int index = parsePosition.getIndex();
            int i11 = index + 4;
            int iC5 = c(index, i11, str);
            if (a(str, i11, '-')) {
                i11++;
            }
            int i12 = i11 + 2;
            int iC6 = c(i11, i12, str);
            if (a(str, i12, '-')) {
                i12++;
            }
            int i13 = i12 + 2;
            int iC7 = c(i12, i13, str);
            boolean zA = a(str, i13, 'T');
            if (!zA && str.length() <= i13) {
                GregorianCalendar gregorianCalendar = new GregorianCalendar(iC5, iC6 - 1, iC7);
                gregorianCalendar.setLenient(false);
                parsePosition.setIndex(i13);
                return gregorianCalendar.getTime();
            }
            if (zA) {
                int i14 = i13 + 1;
                int i15 = i14 + 2;
                iC4 = c(i14, i15, str);
                if (a(str, i15, ':')) {
                    i15++;
                }
                int i16 = i15 + 2;
                iC = c(i15, i16, str);
                if (a(str, i16, ':')) {
                    i16++;
                }
                if (str.length() <= i16 || (cCharAt2 = str.charAt(i16)) == 'Z' || cCharAt2 == '+' || cCharAt2 == '-') {
                    i6 = iC4;
                    i13 = i16;
                } else {
                    i10 = i16 + 2;
                    iC3 = c(i16, i10, str);
                    if (iC3 > 59 && iC3 < 63) {
                        iC3 = 59;
                    }
                    if (a(str, i10, '.')) {
                        int i17 = i10 + 1;
                        int length2 = i17 + 1;
                        while (true) {
                            if (length2 >= str.length()) {
                                length2 = str.length();
                                break;
                            }
                            char cCharAt3 = str.charAt(length2);
                            if (cCharAt3 < '0' || cCharAt3 > '9') {
                                break;
                                break;
                            }
                            length2++;
                        }
                        int iMin = Math.min(length2, i17 + 3);
                        iC2 = c(i17, iMin, str);
                        int i18 = iMin - i17;
                        if (i18 == 1) {
                            iC2 *= 100;
                        } else if (i18 == 2) {
                            iC2 *= 10;
                        }
                        i10 = length2;
                    } else {
                        iC2 = 0;
                    }
                }
                if (str.length() > i10) {
                    throw new IllegalArgumentException("No time zone indicator");
                }
                cCharAt = str.charAt(i10);
                timeZone = f261a;
                if (cCharAt == 'Z') {
                    length = i10 + 1;
                } else {
                    if (cCharAt == '+' && cCharAt != '-') {
                        throw new IndexOutOfBoundsException("Invalid time zone indicator '" + cCharAt + "'");
                    }
                    strSubstring = str.substring(i10);
                    if (strSubstring.length() >= 5) {
                        strSubstring = strSubstring + "00";
                    }
                    length = i10 + strSubstring.length();
                    if (!"+0000".equals(strSubstring) && !"+00:00".equals(strSubstring)) {
                        str3 = "GMT" + strSubstring;
                        timeZone = TimeZone.getTimeZone(str3);
                        id2 = timeZone.getID();
                        if (!id2.equals(str3) && !id2.replace(PairAppsItem.DELIMITER_USER_ID, "").equals(str3)) {
                            throw new IndexOutOfBoundsException("Mismatching time zone indicator: " + str3 + " given, resolves to " + timeZone.getID());
                        }
                    }
                }
                GregorianCalendar gregorianCalendar2 = new GregorianCalendar(timeZone);
                gregorianCalendar2.setLenient(false);
                gregorianCalendar2.set(1, iC5);
                gregorianCalendar2.set(2, iC6 - 1);
                gregorianCalendar2.set(5, iC7);
                gregorianCalendar2.set(11, iC4);
                gregorianCalendar2.set(12, iC);
                gregorianCalendar2.set(13, iC3);
                gregorianCalendar2.set(14, iC2);
                parsePosition.setIndex(length);
                return gregorianCalendar2.getTime();
            }
            i6 = 0;
            iC = 0;
            i10 = i13;
            iC2 = 0;
            iC3 = 0;
            iC4 = i6;
            if (str.length() > i10) {
                throw new IllegalArgumentException("No time zone indicator");
            }
            cCharAt = str.charAt(i10);
            timeZone = f261a;
            if (cCharAt == 'Z') {
                length = i10 + 1;
            } else {
                if (cCharAt == '+') {
                }
                strSubstring = str.substring(i10);
                if (strSubstring.length() >= 5) {
                    strSubstring = strSubstring + "00";
                }
                length = i10 + strSubstring.length();
                if (!"+0000".equals(strSubstring)) {
                    str3 = "GMT" + strSubstring;
                    timeZone = TimeZone.getTimeZone(str3);
                    id2 = timeZone.getID();
                    if (!id2.equals(str3)) {
                        throw new IndexOutOfBoundsException("Mismatching time zone indicator: " + str3 + " given, resolves to " + timeZone.getID());
                    }
                }
            }
            GregorianCalendar gregorianCalendar3 = new GregorianCalendar(timeZone);
            gregorianCalendar3.setLenient(false);
            gregorianCalendar3.set(1, iC5);
            gregorianCalendar3.set(2, iC6 - 1);
            gregorianCalendar3.set(5, iC7);
            gregorianCalendar3.set(11, iC4);
            gregorianCalendar3.set(12, iC);
            gregorianCalendar3.set(13, iC3);
            gregorianCalendar3.set(14, iC2);
            parsePosition.setIndex(length);
            return gregorianCalendar3.getTime();
        } catch (IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException e3) {
            if (str == null) {
                str2 = null;
            } else {
                str2 = "\"" + str + '\"';
            }
            String message = e3.getMessage();
            if (message == null || message.isEmpty()) {
                message = "(" + e3.getClass().getName() + ")";
            }
            ParseException parseException = new ParseException("Failed to parse date [" + str2 + "]: " + message, parsePosition.getIndex());
            parseException.initCause(e3);
            throw parseException;
        }
    }

    public static int c(int i6, int i10, String str) {
        int i11;
        int i12;
        if (i6 < 0 || i10 > str.length() || i6 > i10) {
            throw new NumberFormatException(str);
        }
        if (i6 < i10) {
            i12 = i6 + 1;
            int iDigit = Character.digit(str.charAt(i6), 10);
            if (iDigit < 0) {
                throw new NumberFormatException("Invalid number: " + str.substring(i6, i10));
            }
            i11 = -iDigit;
        } else {
            i11 = 0;
            i12 = i6;
        }
        while (i12 < i10) {
            int i13 = i12 + 1;
            int iDigit2 = Character.digit(str.charAt(i12), 10);
            if (iDigit2 < 0) {
                throw new NumberFormatException("Invalid number: " + str.substring(i6, i10));
            }
            i11 = (i11 * 10) - iDigit2;
            i12 = i13;
        }
        return -i11;
    }
}
