package androidx.recyclerview.widget;

import android.content.Context;
import android.graphics.Insets;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.samsung.android.lib.episode.EternalContract;
import java.io.Serializable;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f3446a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f3447b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f3448c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f3449d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Serializable f3450e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f3451f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Object f3452g;

    public t(Context context, int i6, CoverSyncHelper coverSyncHelper, TaskbarUtil taskbarUtil) {
        mc.a aVar;
        gi.k.m(context, "context");
        com.honeyspace.ui.common.parser.a.u(i6, EternalContract.EXTRA_DEVICE_TYPE);
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f3449d = context;
        mm.j jVarG = gi.k.G(new hc.c(7, this));
        this.f3450e = jVarG;
        int height = ((WindowBounds) jVarG.getValue()).getHeight();
        this.f3446a = height;
        int width = ((WindowBounds) jVarG.getValue()).getWidth() - ((WindowBounds) jVarG.getValue()).getCutout().left;
        this.f3447b = width;
        Insets systemInsets = ((WindowBounds) jVarG.getValue()).getSystemInsets();
        this.f3451f = systemInsets;
        boolean z2 = systemInsets.bottom >= taskbarUtil.getTaskbarHeight(context);
        this.f3448c = z2;
        if (i6 == 0) {
            throw null;
        }
        int i10 = i6 - 1;
        if (i10 == 0) {
            aVar = new mc.a(width, context, height, 2);
        } else if (i10 == 1) {
            int i11 = mc.c.f17734a[coverSyncHelper.getCurrentDisplay(true).ordinal()];
            if (i11 == 1) {
                aVar = new mc.a(context, width, height, z2, 1);
            } else {
                if (i11 != 2) {
                    throw new androidx.fragment.app.y();
                }
                boolean zIsCoverMainSyncEnabled = coverSyncHelper.isCoverMainSyncEnabled();
                if (zIsCoverMainSyncEnabled) {
                    aVar = new mc.a(context, width, height, z2, 1);
                } else {
                    if (zIsCoverMainSyncEnabled) {
                        throw new androidx.fragment.app.y();
                    }
                    aVar = new mc.a(width, context, height, 0);
                }
            }
        } else {
            if (i10 != 2) {
                throw new androidx.fragment.app.y();
            }
            aVar = new mc.a(context, width, height - systemInsets.bottom, z2, 3);
        }
        this.f3452g = aVar;
    }

    public static u b(ArrayDeque arrayDeque, int i6, boolean z2) {
        u uVar;
        Iterator it = arrayDeque.iterator();
        while (true) {
            if (!it.hasNext()) {
                uVar = null;
                break;
            }
            uVar = (u) it.next();
            if (uVar.f3458a == i6 && uVar.f3460c == z2) {
                it.remove();
                break;
            }
        }
        while (it.hasNext()) {
            u uVar2 = (u) it.next();
            if (z2) {
                uVar2.f3459b--;
            } else {
                uVar2.f3459b++;
            }
        }
        return uVar;
    }

    public final void a(x0 x0Var) {
        int i6;
        Object obj;
        Object obj2;
        int i10;
        List list;
        int i11;
        t tVar = this;
        h hVar = x0Var instanceof h ? (h) x0Var : new h(x0Var);
        ArrayDeque arrayDeque = new ArrayDeque();
        List list2 = (List) tVar.f3449d;
        int size = list2.size() - 1;
        int i12 = tVar.f3446a;
        int i13 = tVar.f3447b;
        int i14 = i12;
        while (size >= 0) {
            s sVar = (s) list2.get(size);
            int i15 = sVar.f3431a;
            int i16 = sVar.f3433c;
            int i17 = i15 + i16;
            int i18 = sVar.f3432b;
            int i19 = i16 + i18;
            while (true) {
                i6 = 0;
                obj = tVar.f3450e;
                obj2 = tVar.f3452g;
                if (i14 <= i17) {
                    break;
                }
                i14--;
                int i20 = ((int[]) obj)[i14];
                if ((i20 & 12) != 0) {
                    list = list2;
                    int i21 = i20 >> 4;
                    u uVarB = b(arrayDeque, i21, false);
                    if (uVarB != null) {
                        i11 = i13;
                        int i22 = (i12 - uVarB.f3459b) - 1;
                        hVar.c(i14, i22);
                        if ((i20 & 4) != 0) {
                            hVar.p(i22, 1, ((zn.a) obj2).s(i14, i21));
                        }
                    } else {
                        i11 = i13;
                        arrayDeque.add(new u(i14, (i12 - i14) - 1, true));
                    }
                } else {
                    list = list2;
                    i11 = i13;
                    hVar.n(i14, 1);
                    i12--;
                }
                list2 = list;
                i13 = i11;
            }
            List list3 = list2;
            while (i13 > i19) {
                i13--;
                int i23 = ((int[]) tVar.f3451f)[i13];
                if ((i23 & 12) != 0) {
                    int i24 = i23 >> 4;
                    u uVarB2 = b(arrayDeque, i24, true);
                    if (uVarB2 == null) {
                        arrayDeque.add(new u(i13, i12 - i14, false));
                        i10 = 0;
                    } else {
                        i10 = 0;
                        hVar.c((i12 - uVarB2.f3459b) - 1, i14);
                        if ((i23 & 4) != 0) {
                            hVar.p(i14, 1, ((zn.a) obj2).s(i24, i13));
                        }
                    }
                } else {
                    i10 = i6;
                    hVar.i(i14, 1);
                    i12++;
                }
                tVar = this;
                i6 = i10;
            }
            i14 = sVar.f3431a;
            int i25 = i14;
            int i26 = i18;
            while (i6 < i16) {
                if ((((int[]) obj)[i25] & 15) == 2) {
                    hVar.p(i25, 1, ((zn.a) obj2).s(i25, i26));
                }
                i25++;
                i26++;
                i6++;
            }
            size--;
            tVar = this;
            i13 = i18;
            list2 = list3;
        }
        hVar.a();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public t(zn.a aVar, ArrayList arrayList, int[] iArr, int[] iArr2) {
        Object obj;
        Object obj2;
        Object obj3;
        int i6;
        int i10;
        this.f3449d = arrayList;
        this.f3450e = iArr;
        this.f3451f = iArr2;
        Arrays.fill(iArr, 0);
        Arrays.fill(iArr2, 0);
        this.f3452g = aVar;
        int iX = aVar.x();
        this.f3446a = iX;
        int iW = aVar.w();
        this.f3447b = iW;
        this.f3448c = true;
        s sVar = arrayList.isEmpty() ? null : (s) arrayList.get(0);
        if (sVar == null || sVar.f3431a != 0 || sVar.f3432b != 0) {
            arrayList.add(0, new s(0, 0, 0));
        }
        arrayList.add(new s(iX, iW, 0));
        Iterator it = arrayList.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            obj = this.f3452g;
            obj2 = this.f3451f;
            obj3 = this.f3450e;
            if (!zHasNext) {
                break;
            }
            s sVar2 = (s) it.next();
            for (int i11 = 0; i11 < sVar2.f3433c; i11++) {
                int i12 = sVar2.f3431a + i11;
                int i13 = sVar2.f3432b + i11;
                int i14 = ((zn.a) obj).c(i12, i13) ? 1 : 2;
                ((int[]) obj3)[i12] = (i13 << 4) | i14;
                ((int[]) obj2)[i13] = (i12 << 4) | i14;
            }
        }
        if (this.f3448c) {
            Iterator it2 = arrayList.iterator();
            int i15 = 0;
            while (it2.hasNext()) {
                s sVar3 = (s) it2.next();
                while (true) {
                    i6 = sVar3.f3431a;
                    if (i15 < i6) {
                        int[] iArr3 = (int[]) obj3;
                        if (iArr3[i15] == 0) {
                            int size = arrayList.size();
                            int i16 = 0;
                            for (int i17 = 0; i17 < size; i17++) {
                                s sVar4 = (s) arrayList.get(i17);
                                while (true) {
                                    i10 = sVar4.f3432b;
                                    if (i16 < i10) {
                                        int[] iArr4 = (int[]) obj2;
                                        if (iArr4[i16] == 0) {
                                            zn.a aVar2 = (zn.a) obj;
                                            if (aVar2.d(i15, i16)) {
                                                int i18 = aVar2.c(i15, i16) ? 8 : 4;
                                                iArr3[i15] = (i16 << 4) | i18;
                                                iArr4[i16] = (i15 << 4) | i18;
                                                break;
                                            }
                                        }
                                        i16++;
                                    }
                                }
                                i16 = sVar4.f3433c + i10;
                            }
                        }
                        i15++;
                    }
                }
                i15 = sVar3.f3433c + i6;
            }
        }
    }
}
