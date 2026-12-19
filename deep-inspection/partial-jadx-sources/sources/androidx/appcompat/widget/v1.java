package androidx.appcompat.widget;

import android.database.DataSetObserver;
import androidx.viewpager.widget.ViewPager;
import com.google.android.material.tabs.TabLayout;

/* JADX INFO: loaded from: classes.dex */
public final class v1 extends DataSetObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1334a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1335b;

    public /* synthetic */ v1(int i6, Object obj) {
        this.f1334a = i6;
        this.f1335b = obj;
    }

    @Override // android.database.DataSetObserver
    public final void onChanged() {
        int i6 = this.f1334a;
        Object obj = this.f1335b;
        switch (i6) {
            case 0:
                y1 y1Var = (y1) obj;
                if (y1Var.a()) {
                    y1Var.q();
                }
                break;
            case 1:
                d1.b bVar = (d1.b) obj;
                bVar.f8261e = true;
                bVar.notifyDataSetChanged();
                break;
            case 2:
                ((ViewPager) obj).e();
                break;
            default:
                ((TabLayout) obj).n();
                break;
        }
    }

    @Override // android.database.DataSetObserver
    public final void onInvalidated() {
        int i6 = this.f1334a;
        Object obj = this.f1335b;
        switch (i6) {
            case 0:
                ((y1) obj).dismiss();
                break;
            case 1:
                d1.b bVar = (d1.b) obj;
                bVar.f8261e = false;
                bVar.notifyDataSetInvalidated();
                break;
            case 2:
                ((ViewPager) obj).e();
                break;
            default:
                ((TabLayout) obj).n();
                break;
        }
    }
}
