package ue;

import com.honeyspace.ui.common.widget.WidgetData;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class i1 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f23880e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ArrayList f23881h;

    public /* synthetic */ i1(int i6, ArrayList arrayList) {
        this.f23880e = i6;
        this.f23881h = arrayList;
    }

    public final Object a(mm.f fVar, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f23880e;
        ArrayList arrayList = this.f23881h;
        switch (i6) {
            case 1:
                ((WidgetData) arrayList.get(((Number) fVar.f17966e).intValue())).setLabel(fVar.f17967h.toString());
                break;
            case 2:
                ((WidgetData) arrayList.get(((Number) fVar.f17966e).intValue())).setSpan(fVar.f17967h.toString());
                break;
            default:
                ((WidgetData) arrayList.get(((Number) fVar.f17966e).intValue())).setDescription((CharSequence) fVar.f17967h);
                break;
        }
        return nVar;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        int i6 = this.f23880e;
        mm.n nVar = mm.n.f17980a;
        switch (i6) {
            case 0:
                this.f23881h.add((ee.a) obj);
                break;
            case 1:
                a((mm.f) obj, continuation);
                break;
            case 2:
                a((mm.f) obj, continuation);
                break;
            default:
                a((mm.f) obj, continuation);
                break;
        }
        return nVar;
    }
}
