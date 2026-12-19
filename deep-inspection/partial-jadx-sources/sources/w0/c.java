package w0;

import android.text.SpannableStringBuilder;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f24603d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f24604e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final c f24605f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final c f24606g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f24607a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24608b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final h f24609c;

    static {
        i iVar = j.f24619c;
        f24603d = Character.toString((char) 8206);
        f24604e = Character.toString((char) 8207);
        f24605f = new c(false, 2, iVar);
        f24606g = new c(true, 2, iVar);
    }

    public c(boolean z2, int i6, h hVar) {
        this.f24607a = z2;
        this.f24608b = i6;
        this.f24609c = hVar;
    }

    public static int a(CharSequence charSequence) {
        byte directionality;
        b bVar = new b(charSequence);
        bVar.f24601c = 0;
        int i6 = 0;
        int i10 = 0;
        int i11 = 0;
        while (true) {
            int i12 = bVar.f24601c;
            if (i12 < bVar.f24600b && i6 == 0) {
                CharSequence charSequence2 = bVar.f24599a;
                char cCharAt = charSequence2.charAt(i12);
                bVar.f24602d = cCharAt;
                if (Character.isHighSurrogate(cCharAt)) {
                    int iCodePointAt = Character.codePointAt(charSequence2, bVar.f24601c);
                    bVar.f24601c = Character.charCount(iCodePointAt) + bVar.f24601c;
                    directionality = Character.getDirectionality(iCodePointAt);
                } else {
                    bVar.f24601c++;
                    char c3 = bVar.f24602d;
                    directionality = c3 < 1792 ? b.f24598e[c3] : Character.getDirectionality(c3);
                }
                if (directionality != 0) {
                    if (directionality == 1 || directionality == 2) {
                        if (i11 == 0) {
                            return 1;
                        }
                    } else if (directionality != 9) {
                        switch (directionality) {
                            case 14:
                            case 15:
                                i11++;
                                i10 = -1;
                                continue;
                            case 16:
                            case 17:
                                i11++;
                                i10 = 1;
                                continue;
                            case 18:
                                i11--;
                                i10 = 0;
                                continue;
                        }
                    }
                } else if (i11 == 0) {
                    return -1;
                }
                i6 = i11;
            }
        }
        if (i6 == 0) {
            return 0;
        }
        if (i10 != 0) {
            return i10;
        }
        while (bVar.f24601c > 0) {
            switch (bVar.a()) {
                case 14:
                case 15:
                    if (i6 == i11) {
                        return -1;
                    }
                    i11--;
                    break;
                case 16:
                case 17:
                    if (i6 == i11) {
                        return 1;
                    }
                    i11--;
                    break;
                case 18:
                    i11++;
                    break;
                default:
                    break;
            }
        }
        return 0;
    }

    public static int b(CharSequence charSequence) {
        b bVar = new b(charSequence);
        bVar.f24601c = bVar.f24600b;
        int i6 = 0;
        while (true) {
            int i10 = i6;
            while (bVar.f24601c > 0) {
                byte bA = bVar.a();
                if (bA == 0) {
                    if (i10 == 0) {
                        return -1;
                    }
                    if (i6 == 0) {
                        i6 = i10;
                    }
                } else if (bA == 1 || bA == 2) {
                    if (i10 == 0) {
                        return 1;
                    }
                    if (i6 == 0) {
                        i6 = i10;
                    }
                } else if (bA != 9) {
                    switch (bA) {
                        case 14:
                        case 15:
                            if (i6 == i10) {
                                return -1;
                            }
                            i10--;
                            break;
                        case 16:
                        case 17:
                            if (i6 == i10) {
                                return 1;
                            }
                            i10--;
                            break;
                        case 18:
                            i10++;
                            break;
                        default:
                            if (i6 == 0) {
                                i6 = i10;
                            }
                            break;
                    }
                } else {
                    continue;
                }
            }
            return 0;
        }
    }

    public final SpannableStringBuilder c(CharSequence charSequence, h hVar) {
        String str;
        if (charSequence == null) {
            return null;
        }
        boolean zF = hVar.f(charSequence, charSequence.length());
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        boolean z2 = (this.f24608b & 2) != 0;
        String str2 = f24604e;
        String str3 = f24603d;
        boolean z3 = this.f24607a;
        if (z2) {
            boolean zF2 = (zF ? j.f24618b : j.f24617a).f(charSequence, charSequence.length());
            if (z3 || !(zF2 || a(charSequence) == 1)) {
                str = (!z3 || (zF2 && a(charSequence) != -1)) ? "" : str2;
            } else {
                str = str3;
            }
            spannableStringBuilder.append((CharSequence) str);
        }
        if (zF != z3) {
            spannableStringBuilder.append(zF ? (char) 8235 : (char) 8234);
            spannableStringBuilder.append(charSequence);
            spannableStringBuilder.append((char) 8236);
        } else {
            spannableStringBuilder.append(charSequence);
        }
        boolean zF3 = (zF ? j.f24618b : j.f24617a).f(charSequence, charSequence.length());
        if (!z3 && (zF3 || b(charSequence) == 1)) {
            str2 = str3;
        } else if (!z3 || (zF3 && b(charSequence) != -1)) {
            str2 = "";
        }
        spannableStringBuilder.append((CharSequence) str2);
        return spannableStringBuilder;
    }
}
