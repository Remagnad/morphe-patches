package s9;

import android.content.Context;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes.dex */
public final class t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ContentsViewModel f22283a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Context f22284b;

    public t0(ContentsViewModel contentsViewModel, Context context) {
        this.f22283a = contentsViewModel;
        this.f22284b = context;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object a(String str, Continuation continuation) throws InterruptedException {
        s0 s0Var;
        Context context;
        t0 t0Var;
        List list;
        ContentsViewModel contentsViewModel;
        n0 n0Var;
        if (continuation instanceof s0) {
            s0Var = (s0) continuation;
            int i6 = s0Var.f22276k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                s0Var.f22276k = i6 - Integer.MIN_VALUE;
            } else {
                s0Var = new s0(this, continuation);
            }
        } else {
            s0Var = new s0(this, continuation);
        }
        Object obj = s0Var.f22274i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = s0Var.f22276k;
        mm.n nVar = mm.n.f17980a;
        int i11 = 1;
        if (i10 != 0) {
            if (i10 == 1) {
                str = (String) s0Var.f22273h;
                this = s0Var.f22272e;
                uh.a.l0(obj);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                list = (List) s0Var.f22273h;
                t0Var = s0Var.f22272e;
                uh.a.l0(obj);
            }
            contentsViewModel = t0Var.f22283a;
            contentsViewModel.f6329n = list;
            n0Var = contentsViewModel.f6331p;
            if (n0Var != null) {
                n0Var.a(nm.m.W0(contentsViewModel.f6328m), false);
            }
            return nVar;
        }
        uh.a.l0(obj);
        o9.p pVar = this.f22283a.f6322e;
        List listO = uh.a.O(str);
        s0Var.f22272e = this;
        s0Var.f22273h = str;
        s0Var.f22276k = 1;
        pVar.c(listO);
        if (nVar == coroutine_suspended) {
            return coroutine_suspended;
        }
        ArrayList arrayListX0 = nm.m.X0(this.f22283a.f6329n);
        arrayListX0.removeIf(new u4.o0(20, new f3.a(str, i11)));
        List listW0 = nm.m.W0(arrayListX0);
        ContentsViewModel contentsViewModel2 = this.f22283a;
        n0 n0Var2 = contentsViewModel2.f6331p;
        if (n0Var2 != null) {
            context = n0Var2.f22228a.getRoot().getContext();
            gi.k.l(context, "binding.root.context");
        } else {
            context = this.f22284b;
        }
        s0Var.f22272e = this;
        s0Var.f22273h = listW0;
        s0Var.f22276k = 2;
        if (ContentsViewModel.a(context, contentsViewModel2, listW0, s0Var) == coroutine_suspended) {
            return coroutine_suspended;
        }
        t0Var = this;
        list = listW0;
        contentsViewModel = t0Var.f22283a;
        contentsViewModel.f6329n = list;
        n0Var = contentsViewModel.f6331p;
        if (n0Var != null) {
            n0Var.a(nm.m.W0(contentsViewModel.f6328m), false);
        }
        return nVar;
    }
}
