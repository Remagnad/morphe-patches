package androidx.media;

import android.support.v4.media.e;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class AudioAttributesImplBase implements AudioAttributesImpl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2290a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f2291b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f2292c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f2293d = -1;

    public final boolean equals(Object obj) {
        int i6;
        int i10;
        if (!(obj instanceof AudioAttributesImplBase)) {
            return false;
        }
        AudioAttributesImplBase audioAttributesImplBase = (AudioAttributesImplBase) obj;
        if (this.f2291b != audioAttributesImplBase.f2291b) {
            return false;
        }
        int i11 = this.f2292c;
        int i12 = audioAttributesImplBase.f2292c;
        int i13 = audioAttributesImplBase.f2293d;
        if (i13 == -1) {
            int i14 = audioAttributesImplBase.f2290a;
            int i15 = AudioAttributesCompat.f2286b;
            if ((i12 & 1) != 1) {
                i6 = 4;
                if ((i12 & 4) != 4) {
                    switch (i14) {
                        case 2:
                            i6 = 0;
                            break;
                        case 3:
                            i10 = 8;
                            i6 = i10;
                            break;
                        case 4:
                            break;
                        case 5:
                        case 7:
                        case 8:
                        case 9:
                        case 10:
                            i10 = 5;
                            i6 = i10;
                            break;
                        case 6:
                            i10 = 2;
                            i6 = i10;
                            break;
                        case 11:
                            i10 = 10;
                            i6 = i10;
                            break;
                        case 12:
                        default:
                            i10 = 3;
                            i6 = i10;
                            break;
                        case 13:
                            i6 = 1;
                            break;
                    }
                } else {
                    i6 = 6;
                }
            } else {
                i6 = 7;
            }
        } else {
            i6 = i13;
        }
        if (i6 == 6) {
            i12 |= 4;
        } else if (i6 == 7) {
            i12 |= 1;
        }
        return i11 == (i12 & 273) && this.f2290a == audioAttributesImplBase.f2290a && this.f2293d == i13;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f2291b), Integer.valueOf(this.f2292c), Integer.valueOf(this.f2290a), Integer.valueOf(this.f2293d)});
    }

    public final String toString() {
        String strL;
        StringBuilder sb2 = new StringBuilder("AudioAttributesCompat:");
        if (this.f2293d != -1) {
            sb2.append(" stream=");
            sb2.append(this.f2293d);
            sb2.append(" derived");
        }
        sb2.append(" usage=");
        int i6 = this.f2290a;
        int i10 = AudioAttributesCompat.f2286b;
        switch (i6) {
            case 0:
                strL = "USAGE_UNKNOWN";
                break;
            case 1:
                strL = "USAGE_MEDIA";
                break;
            case 2:
                strL = "USAGE_VOICE_COMMUNICATION";
                break;
            case 3:
                strL = "USAGE_VOICE_COMMUNICATION_SIGNALLING";
                break;
            case 4:
                strL = "USAGE_ALARM";
                break;
            case 5:
                strL = "USAGE_NOTIFICATION";
                break;
            case 6:
                strL = "USAGE_NOTIFICATION_RINGTONE";
                break;
            case 7:
                strL = "USAGE_NOTIFICATION_COMMUNICATION_REQUEST";
                break;
            case 8:
                strL = "USAGE_NOTIFICATION_COMMUNICATION_INSTANT";
                break;
            case 9:
                strL = "USAGE_NOTIFICATION_COMMUNICATION_DELAYED";
                break;
            case 10:
                strL = "USAGE_NOTIFICATION_EVENT";
                break;
            case 11:
                strL = "USAGE_ASSISTANCE_ACCESSIBILITY";
                break;
            case 12:
                strL = "USAGE_ASSISTANCE_NAVIGATION_GUIDANCE";
                break;
            case 13:
                strL = "USAGE_ASSISTANCE_SONIFICATION";
                break;
            case 14:
                strL = "USAGE_GAME";
                break;
            case 15:
            default:
                strL = e.l("unknown usage ", i6);
                break;
            case 16:
                strL = "USAGE_ASSISTANT";
                break;
        }
        sb2.append(strL);
        sb2.append(" content=");
        sb2.append(this.f2291b);
        sb2.append(" flags=0x");
        sb2.append(Integer.toHexString(this.f2292c).toUpperCase());
        return sb2.toString();
    }
}
