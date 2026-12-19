package q;

import android.content.Context;
import android.os.Message;
import android.view.View;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class b extends kotlin.jvm.internal.k implements um.f {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final b f20438h = new b(3);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final b f20439i = new b(4);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final b f20440j = new b(5);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final b f20441k = new b(6);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20442e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(int i6) {
        super(3);
        this.f20442e = i6;
    }

    public final void a() {
        switch (this.f20442e) {
            case 0:
                gi.k.m(null, "$noName_0");
                gi.k.m(null, "slots");
                throw null;
            case 1:
                gi.k.m(null, "$noName_0");
                gi.k.m(null, "slots");
                throw null;
            default:
                gi.k.m(null, "$noName_0");
                gi.k.m(null, "slots");
                throw null;
        }
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        n nVar = n.f17980a;
        switch (this.f20442e) {
            case 0:
                android.support.v4.media.e.w(obj);
                android.support.v4.media.e.w(obj2);
                android.support.v4.media.e.w(obj3);
                a();
                throw null;
            case 1:
                android.support.v4.media.e.w(obj);
                android.support.v4.media.e.w(obj2);
                android.support.v4.media.e.w(obj3);
                a();
                throw null;
            case 2:
                android.support.v4.media.e.w(obj);
                android.support.v4.media.e.w(obj2);
                android.support.v4.media.e.w(obj3);
                a();
                throw null;
            case 3:
                gi.k.m((Context) obj, "<anonymous parameter 0>");
                return nVar;
            case 4:
                gi.k.m((Message) obj, "<anonymous parameter 0>");
                gi.k.m((PairAppsItem) obj2, "<anonymous parameter 1>");
                gi.k.m((View) obj3, "<anonymous parameter 2>");
                return nVar;
            case 5:
                ((Number) obj).intValue();
                ((Boolean) obj2).booleanValue();
                ((Boolean) obj3).booleanValue();
                return nVar;
            default:
                ((Number) obj).intValue();
                ((Boolean) obj2).booleanValue();
                return nVar;
        }
    }
}
