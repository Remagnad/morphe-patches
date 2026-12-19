package androidx.dynamicanimation.animation;

import android.os.SystemClock;
import android.view.Choreographer;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Choreographer.FrameCallback {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1904e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f1905h;

    public /* synthetic */ b(int i6, Object obj) {
        this.f1904e = i6;
        this.f1905h = obj;
    }

    @Override // android.view.Choreographer.FrameCallback
    public final void doFrame(long j10) {
        boolean z2;
        int i6 = this.f1904e;
        Object obj = this.f1905h;
        switch (i6) {
            case 0:
                j4.c cVar = (j4.c) ((c) obj).f24615h;
                ((d) cVar.f14778h).f1913e = SystemClock.uptimeMillis();
                d dVar = (d) cVar.f14778h;
                long j11 = dVar.f1913e;
                long jUptimeMillis = SystemClock.uptimeMillis();
                int i10 = 0;
                while (true) {
                    ArrayList arrayList = dVar.f1910b;
                    if (i10 >= arrayList.size()) {
                        if (dVar.f1914f) {
                            int size = arrayList.size();
                            while (true) {
                                size--;
                                if (size < 0) {
                                    dVar.f1914f = false;
                                } else if (arrayList.get(size) == null) {
                                    arrayList.remove(size);
                                }
                            }
                        }
                        if (((d) cVar.f14778h).f1910b.size() > 0) {
                            d dVar2 = (d) cVar.f14778h;
                            if (dVar2.f1912d == null) {
                                dVar2.f1912d = new c(dVar2.f1911c);
                            }
                            dVar2.f1912d.n();
                            return;
                        }
                        return;
                    }
                    a aVar = (a) arrayList.get(i10);
                    if (aVar != null) {
                        androidx.collection.k kVar = dVar.f1909a;
                        Long l10 = (Long) kVar.get(aVar);
                        if (l10 == null) {
                            z2 = true;
                        } else if (l10.longValue() < jUptimeMillis) {
                            kVar.remove(aVar);
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        if (z2) {
                            k kVar2 = (k) aVar;
                            long j12 = kVar2.f1933i;
                            if (j12 == 0) {
                                kVar2.f1933i = j11;
                                kVar2.f(kVar2.f1926b);
                            } else {
                                kVar2.f1933i = j11;
                                boolean zJ = kVar2.j(j11 - j12);
                                float fMin = Math.min(kVar2.f1926b, kVar2.f1931g);
                                kVar2.f1926b = fMin;
                                float fMax = Math.max(fMin, kVar2.f1932h);
                                kVar2.f1926b = fMax;
                                kVar2.f(fMax);
                                if (zJ) {
                                    kVar2.d(false);
                                }
                            }
                        }
                    }
                    i10++;
                }
                break;
            default:
                vb.h hVar = (vb.h) obj;
                if (!hVar.f24428k) {
                    LogTagBuildersKt.info(hVar, "doFrame return : service is disconnected");
                    return;
                }
                int i11 = hVar.f24429l;
                if (i11 == 1 || i11 == 2) {
                    Choreographer.getInstance().postFrameCallback(this);
                }
                if (hVar.f24435r.isEmpty()) {
                    return;
                }
                try {
                    Object objPoll = ((vb.h) obj).f24435r.poll();
                    gi.k.l(objPoll, "scrollPosition.poll()");
                    int iIntValue = ((Number) objPoll).intValue();
                    View view = ((vb.h) obj).f24432o;
                    if (view == null) {
                        gi.k.Z("contentView");
                        throw null;
                    }
                    float f10 = iIntValue;
                    view.setX(f10);
                    um.c cVar2 = ((vb.h) obj).f24437t;
                    if (cVar2 != null) {
                        cVar2.invoke(Float.valueOf(f10 / ((vb.h) obj).f24424e.getResources().getDisplayMetrics().widthPixels));
                    }
                    LogTagBuildersKt.info((vb.h) obj, "doFrame : " + iIntValue);
                    return;
                } catch (NullPointerException e3) {
                    LogTagBuildersKt.errorInfo(hVar, "doFrame " + e3);
                    return;
                }
        }
    }
}
