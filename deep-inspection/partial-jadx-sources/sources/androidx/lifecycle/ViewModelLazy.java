package androidx.lifecycle;

import androidx.lifecycle.ViewModel;
import androidx.lifecycle.viewmodel.CreationExtras;
import bn.c;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import mm.d;

/* JADX INFO: loaded from: classes.dex */
public final class ViewModelLazy<VM extends ViewModel> implements d {
    private VM cached;
    private final um.a extrasProducer;
    private final um.a factoryProducer;
    private final um.a storeProducer;
    private final c viewModelClass;

    /* JADX INFO: renamed from: androidx.lifecycle.ViewModelLazy$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.a {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final CreationExtras.Empty mo181invoke() {
            return CreationExtras.Empty.INSTANCE;
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ViewModelLazy(c cVar, um.a aVar, um.a aVar2) {
        this(cVar, aVar, aVar2, null, 8, null);
        gi.k.m(cVar, "viewModelClass");
        gi.k.m(aVar, "storeProducer");
        gi.k.m(aVar2, "factoryProducer");
    }

    public boolean isInitialized() {
        return this.cached != null;
    }

    public ViewModelLazy(c cVar, um.a aVar, um.a aVar2, um.a aVar3) {
        gi.k.m(cVar, "viewModelClass");
        gi.k.m(aVar, "storeProducer");
        gi.k.m(aVar2, "factoryProducer");
        gi.k.m(aVar3, "extrasProducer");
        this.viewModelClass = cVar;
        this.storeProducer = aVar;
        this.factoryProducer = aVar2;
        this.extrasProducer = aVar3;
    }

    @Override // mm.d
    public VM getValue() {
        VM vm2 = this.cached;
        if (vm2 != null) {
            return vm2;
        }
        VM vm3 = (VM) new ViewModelProvider((ViewModelStore) this.storeProducer.mo181invoke(), (ViewModelProvider.Factory) this.factoryProducer.mo181invoke(), (CreationExtras) this.extrasProducer.mo181invoke()).get(tm.a.E(this.viewModelClass));
        this.cached = vm3;
        return vm3;
    }

    public /* synthetic */ ViewModelLazy(c cVar, um.a aVar, um.a aVar2, um.a aVar3, int i6, f fVar) {
        this(cVar, aVar, aVar2, (i6 & 8) != 0 ? AnonymousClass1.INSTANCE : aVar3);
    }
}
