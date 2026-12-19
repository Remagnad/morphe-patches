package xb;

import android.graphics.Rect;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HomeView f25316e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f25317h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f25318i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f25319j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f25320k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f25321l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(HomeView homeView, boolean z2, int i6, int i10, int i11, int i12) {
        super(0);
        this.f25316e = homeView;
        this.f25317h = z2;
        this.f25318i = i6;
        this.f25319j = i10;
        this.f25320k = i11;
        this.f25321l = i12;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0033  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        List<Rect> list;
        super/*android.widget.FrameLayout*/.onLayout(this.f25317h, this.f25318i, this.f25319j, this.f25320k, this.f25321l);
        HomeView homeView = this.f25316e;
        homeView.f6913p.clear();
        ArrayList arrayList = homeView.f6913p;
        arrayList.add(new Rect(this.f25318i, this.f25319j, this.f25320k, this.f25321l));
        if (homeView.f6914q) {
            list = arrayList;
            if (!homeView.hasWindowFocus()) {
                list = nm.o.f18313e;
            }
        } else {
            list = nm.o.f18313e;
        }
        homeView.setSystemGestureExclusionRects(list);
        return mm.n.f17980a;
    }
}
