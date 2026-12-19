package androidx.activity.result;

import java.io.Serializable;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public final class e extends d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f674a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Serializable f675b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ c.a f676c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f677d;

    public /* synthetic */ e(Object obj, Serializable serializable, c.a aVar, int i6) {
        this.f674a = i6;
        this.f677d = obj;
        this.f675b = serializable;
        this.f676c = aVar;
    }

    @Override // androidx.activity.result.d
    public final void a(Object obj) throws Exception {
        int i6 = this.f674a;
        c.a aVar = this.f676c;
        Object obj2 = this.f677d;
        Serializable serializable = this.f675b;
        switch (i6) {
            case 0:
                h hVar = (h) obj2;
                String str = (String) serializable;
                Integer num = (Integer) hVar.f684c.get(str);
                if (num != null) {
                    hVar.f686e.add(str);
                    try {
                        ((h) obj2).b(num.intValue(), aVar, obj);
                        return;
                    } catch (Exception e3) {
                        hVar.f686e.remove(str);
                        throw e3;
                    }
                }
                throw new IllegalStateException("Attempting to launch an unregistered ActivityResultLauncher with contract " + aVar + " and input " + obj + ". You must ensure the ActivityResultLauncher is registered before calling launch().");
            case 1:
                h hVar2 = (h) obj2;
                String str2 = (String) serializable;
                Integer num2 = (Integer) hVar2.f684c.get(str2);
                if (num2 != null) {
                    hVar2.f686e.add(str2);
                    try {
                        ((h) obj2).b(num2.intValue(), aVar, obj);
                        return;
                    } catch (Exception e10) {
                        hVar2.f686e.remove(str2);
                        throw e10;
                    }
                }
                throw new IllegalStateException("Attempting to launch an unregistered ActivityResultLauncher with contract " + aVar + " and input " + obj + ". You must ensure the ActivityResultLauncher is registered before calling launch().");
            default:
                d dVar = (d) ((AtomicReference) serializable).get();
                if (dVar == null) {
                    throw new IllegalStateException("Operation cannot be started before fragment is in created state");
                }
                dVar.a(obj);
                return;
        }
    }

    @Override // androidx.activity.result.d
    public final void b() {
        int i6 = this.f674a;
        Object obj = this.f677d;
        Serializable serializable = this.f675b;
        switch (i6) {
            case 0:
                ((h) obj).f((String) serializable);
                break;
            case 1:
                ((h) obj).f((String) serializable);
                break;
            default:
                d dVar = (d) ((AtomicReference) serializable).getAndSet(null);
                if (dVar != null) {
                    dVar.b();
                }
                break;
        }
    }
}
