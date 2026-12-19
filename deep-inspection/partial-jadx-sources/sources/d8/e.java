package d8;

import android.util.SparseArray;
import android.util.SparseIntArray;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolderKt;
import com.samsung.android.sdk.cover.ScoverState;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f8385a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final SparseArray f8386b;

    static {
        int[][] iArr = {new int[]{48, 48}, new int[]{49, 49}, new int[]{50, 50}, new int[]{97, 50}, new int[]{98, 50}, new int[]{99, 50}, new int[]{224, 50}, new int[]{225, 50}, new int[]{226, 50}, new int[]{227, 50}, new int[]{228, 50}, new int[]{229, 50}, new int[]{230, 50}, new int[]{257, 50}, new int[]{259, 50}, new int[]{261, 50}, new int[]{231, 50}, new int[]{263, 50}, new int[]{269, 50}, new int[]{51, 51}, new int[]{100, 51}, new int[]{101, 51}, new int[]{102, 51}, new int[]{395, 51}, new int[]{396, 51}, new int[]{232, 51}, new int[]{233, 51}, new int[]{234, 51}, new int[]{234, 51}, new int[]{235, 51}, new int[]{275, 51}, new int[]{277, 51}, new int[]{281, 51}, new int[]{477, 51}, new int[]{52, 52}, new int[]{103, 52}, new int[]{104, 52}, new int[]{105, 52}, new int[]{289, 52}, new int[]{487, 52}, new int[]{236, 52}, new int[]{237, 52}, new int[]{238, 52}, new int[]{239, 52}, new int[]{297, 52}, new int[]{303, 52}, new int[]{305, 52}, new int[]{53, 53}, new int[]{106, 53}, new int[]{107, 53}, new int[]{108, 53}, new int[]{311, 53}, new int[]{316, 53}, new int[]{322, 53}, new int[]{54, 54}, new int[]{109, 54}, new int[]{110, 54}, new int[]{111, 54}, new int[]{241, 54}, new int[]{324, 54}, new int[]{326, 54}, new int[]{242, 54}, new int[]{243, 54}, new int[]{244, 54}, new int[]{245, 54}, new int[]{246, 54}, new int[]{248, 54}, new int[]{55, 55}, new int[]{112, 55}, new int[]{113, 55}, new int[]{114, 55}, new int[]{115, 55}, new int[]{341, 55}, new int[]{345, 55}, new int[]{352, 55}, new int[]{353, 55}, new int[]{56, 56}, new int[]{116, 56}, new int[]{117, 56}, new int[]{118, 56}, new int[]{355, 56}, new int[]{357, 56}, new int[]{249, 56}, new int[]{AppTransitionParams.TransitionParams.CLOSING_TRANSITION_DURATION_MS, 56}, new int[]{251, 56}, new int[]{252, 56}, new int[]{363, 56}, new int[]{367, 56}, new int[]{371, 56}, new int[]{57, 57}, new int[]{119, 57}, new int[]{120, 57}, new int[]{121, 57}, new int[]{122, 57}, new int[]{253, 57}, new int[]{ScoverState.TYPE_NFC_SMART_COVER, 57}, new int[]{378, 57}, new int[]{380, 57}, new int[]{382, 57}, new int[]{42, 42}, new int[]{35, 35}, new int[]{32, 94}};
        f8385a = new SparseIntArray();
        int i6 = 0;
        for (int i10 = 102; i6 < i10; i10 = 102) {
            int[] iArr2 = iArr[i6];
            f8385a.put(iArr2[0], iArr2[1]);
            i6++;
        }
        int[][] iArr3 = {new int[]{49, HoneyAppWidgetHostHolderKt.COVER_HOST_ID}, new int[]{12549, HoneyAppWidgetHostHolderKt.COVER_HOST_ID}, new int[]{12550, HoneyAppWidgetHostHolderKt.COVER_HOST_ID}, new int[]{12551, HoneyAppWidgetHostHolderKt.COVER_HOST_ID}, new int[]{12552, HoneyAppWidgetHostHolderKt.COVER_HOST_ID}, new int[]{19968, HoneyAppWidgetHostHolderKt.COVER_HOST_ID}, new int[]{50, 1026}, new int[]{12553, 1026}, new int[]{12554, 1026}, new int[]{12555, 1026}, new int[]{12556, 1026}, new int[]{20008, 1026}, new int[]{51, 1027}, new int[]{12557, 1027}, new int[]{12558, 1027}, new int[]{12555, 1027}, new int[]{12559, 1027}, new int[]{20031, 1027}, new int[]{52, 1028}, new int[]{12560, 1028}, new int[]{12561, 1028}, new int[]{12562, 1028}, new int[]{20022, 1028}, new int[]{53, 1029}, new int[]{12563, 1029}, new int[]{12564, 1029}, new int[]{12565, 1029}, new int[]{12566, 1029}, new int[]{20059, 1029}, new int[]{54, 1030}, new int[]{12567, 1030}, new int[]{12568, 1030}, new int[]{12569, 1030}, new int[]{55, 1031}, new int[]{12570, 1031}, new int[]{12571, 1031}, new int[]{12572, 1031}, new int[]{12573, 1031}, new int[]{56, 1032}, new int[]{12574, 1032}, new int[]{12575, 1032}, new int[]{12576, 1032}, new int[]{12577, 1032}, new int[]{57, 1033}, new int[]{12578, 1033}, new int[]{12579, 1033}, new int[]{12580, 1033}, new int[]{12581, 1033}, new int[]{12582, 1033}, new int[]{48, 1069}, new int[]{12583, 1069}, new int[]{12584, 1069}, new int[]{12585, 1069}};
        f8386b = new SparseArray();
        for (int i11 = 0; i11 < 53; i11++) {
            int[] iArr4 = iArr3[i11];
            f8386b.put(iArr4[0], Character.valueOf((char) iArr4[1]));
        }
    }

    public static char a(char c3) {
        Character.UnicodeBlock unicodeBlockOf = Character.UnicodeBlock.of(c3);
        k.l(unicodeBlockOf, "of(code)");
        if (unicodeBlockOf == Character.UnicodeBlock.BASIC_LATIN || unicodeBlockOf == Character.UnicodeBlock.LATIN_1_SUPPLEMENT || unicodeBlockOf == Character.UnicodeBlock.LATIN_EXTENDED_A || unicodeBlockOf == Character.UnicodeBlock.LATIN_EXTENDED_B || unicodeBlockOf == Character.UnicodeBlock.LATIN_EXTENDED_ADDITIONAL) {
            c3 = (char) f8385a.get(Character.toLowerCase(c3), 42);
        }
        Object obj = f8386b.get(c3, '*');
        k.l(obj, "CODE_TO_ACTION_CHAR_MAP.get(code, actionChar)");
        return ((Character) obj).charValue();
    }

    public static String b(String str) {
        k.m(str, "Display_name");
        if (str.length() == 0) {
            return null;
        }
        StringBuilder sb2 = new StringBuilder();
        int length = str.length();
        for (int i6 = 0; i6 < length; i6++) {
            sb2.append(a(str.charAt(i6)));
        }
        return sb2.toString();
    }
}
