package a;

import android.app.Activity;
import android.content.Intent;
import android.content.IntentSender;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import androidx.activity.f;
import androidx.emoji2.text.h;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k0;
import androidx.recyclerview.widget.l0;
import androidx.recyclerview.widget.n0;
import androidx.recyclerview.widget.t1;
import androidx.recyclerview.widget.t2;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import f.u0;
import gi.k;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import n0.d;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f13h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f14i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Object f15j;

    public /* synthetic */ b(Object obj, int i6, Object obj2, int i10) {
        this.f12e = i10;
        this.f15j = obj;
        this.f13h = i6;
        this.f14i = obj2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.Runnable
    public final void run() {
        androidx.activity.result.b bVar;
        int i6 = this.f12e;
        int i10 = 0;
        boolean z2 = true;
        Object obj = this.f15j;
        int i11 = this.f13h;
        Object obj2 = this.f14i;
        switch (i6) {
            case 0:
                ((c) obj).a(i11, (Bundle) obj2);
                break;
            case 1:
                f fVar = (f) obj;
                Object obj3 = ((j4.c) obj2).f14778h;
                String str = (String) fVar.f683b.get(Integer.valueOf(i11));
                if (str != null) {
                    androidx.activity.result.f fVar2 = (androidx.activity.result.f) fVar.f687f.get(str);
                    if (fVar2 == null || (bVar = fVar2.f678a) == null) {
                        fVar.f689h.remove(str);
                        fVar.f688g.put(str, obj3);
                    } else if (fVar.f686e.remove(str)) {
                        bVar.b(obj3);
                    }
                    break;
                }
                break;
            case 2:
                ((f) obj).a(i11, 0, new Intent().setAction("androidx.activity.result.contract.action.INTENT_SENDER_REQUEST").putExtra("androidx.activity.result.contract.extra.SEND_INTENT_EXCEPTION", (IntentSender.SendIntentException) obj2));
                break;
            case 3:
                String[] strArr = (String[]) obj2;
                int[] iArr = new int[strArr.length];
                Activity activity = (Activity) obj;
                PackageManager packageManager = activity.getPackageManager();
                String packageName = activity.getPackageName();
                int length = strArr.length;
                while (i10 < length) {
                    iArr[i10] = packageManager.checkPermission(strArr[i10], packageName);
                    i10++;
                }
                ((d) activity).onRequestPermissionsResult(i11, strArr, iArr);
                break;
            case 4:
                k kVar = (k) ((u0) obj2).f10108h;
                if (kVar != null) {
                    kVar.J(i11);
                }
                break;
            case 5:
                List list = (List) obj2;
                int size = list.size();
                if (i11 == 1) {
                    while (i10 < size) {
                        ((h) list.get(i10)).b();
                        i10++;
                    }
                } else {
                    while (i10 < size) {
                        ((h) list.get(i10)).a();
                        i10++;
                    }
                }
                break;
            case 6:
                n0 n0Var = (n0) obj;
                RecyclerView recyclerView = n0Var.f3321r;
                l0 l0Var = n0Var.f3316m;
                if (recyclerView != null && recyclerView.isAttachedToWindow()) {
                    k0 k0Var = (k0) obj2;
                    if (!k0Var.f3277q) {
                        t2 t2Var = k0Var.f3271k;
                        if (t2Var.getAbsoluteAdapterPosition() != -1) {
                            StringBuilder sb2 = new StringBuilder("postDispatchSwipe$run: mRecyclerView = ");
                            sb2.append(n0Var.f3321r);
                            sb2.append(", isAttachedToWindow = ");
                            sb2.append(n0Var.f3321r.isAttachedToWindow());
                            sb2.append(", !anim.mOverridden = ");
                            sb2.append(!k0Var.f3277q);
                            sb2.append(", anim.mViewHolder.getAdapterPosition() = ");
                            sb2.append(t2Var.getAdapterPosition());
                            Log.i("ItemTouchHelper", sb2.toString());
                            t1 itemAnimator = n0Var.f3321r.getItemAnimator();
                            if (itemAnimator == null || !itemAnimator.j()) {
                                ArrayList arrayList = n0Var.f3319p;
                                int size2 = arrayList.size();
                                int i12 = 0;
                                while (true) {
                                    if (i12 >= size2) {
                                        z2 = false;
                                    } else if (((k0) arrayList.get(i12)).f3278r) {
                                        i12++;
                                    }
                                }
                                if (!z2) {
                                    Log.i("ItemTouchHelper", "postDispatchSwipe$run: mCallback.onSwiped anim.mViewHolder = " + t2Var + ", anim.mViewHolder.itemView = " + t2Var.itemView + " swipeDir=" + i11);
                                    l0Var.k(t2Var);
                                    n0Var.n(t2Var, false);
                                }
                            }
                            n0Var.f3321r.post(this);
                        }
                    }
                }
                StringBuilder sb3 = new StringBuilder("Failed to call mCallback.onSwiped()!, call seslOnSwipeFailed, flag = 0x");
                k0 k0Var2 = (k0) obj2;
                sb3.append(Integer.toHexString(k0Var2.f3271k.getFlags()));
                Log.i("ItemTouchHelper", sb3.toString());
                l0Var.getClass();
                n0Var.n(k0Var2.f3271k, false);
                break;
            default:
                ((BottomSheetBehavior) obj).G((View) obj2, i11, false);
                break;
        }
    }

    public /* synthetic */ b(Object obj, Object obj2, int i6, int i10) {
        this.f12e = i10;
        this.f15j = obj;
        this.f14i = obj2;
        this.f13h = i6;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(h hVar, int i6) {
        this.f12e = 5;
        h[] hVarArr = new h[1];
        if (hVar != null) {
            hVarArr[0] = hVar;
            this(Arrays.asList(hVarArr), i6, null);
            return;
        }
        throw new NullPointerException("initCallback cannot be null");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public b(ArrayList arrayList, int i6) {
        this(arrayList, i6, null);
        this.f12e = 5;
    }

    public b(List list, int i6, Throwable th2) {
        this.f12e = 5;
        if (list != null) {
            this.f14i = new ArrayList(list);
            this.f13h = i6;
            this.f15j = th2;
            return;
        }
        throw new NullPointerException("initCallbacks cannot be null");
    }
}
