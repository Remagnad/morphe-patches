package s2;

import android.content.Context;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.y0;
import androidx.viewpager.widget.ViewPager;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.button.MaterialButtonToggleGroup;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.internal.NavigationMenuItemView;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneSwitch;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends y0.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21854e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f21855h;

    public /* synthetic */ a0(int i6, Object obj) {
        this.f21854e = i6;
        this.f21855h = obj;
    }

    @Override // y0.c
    public final boolean dispatchPopulateAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        switch (this.f21854e) {
            case 7:
                return ((y0.c) this.f21855h).dispatchPopulateAccessibilityEvent(view, accessibilityEvent);
            default:
                return super.dispatchPopulateAccessibilityEvent(view, accessibilityEvent);
        }
    }

    @Override // y0.c
    public final z0.k getAccessibilityNodeProvider(View view) {
        switch (this.f21854e) {
            case 7:
                return ((y0.c) this.f21855h).getAccessibilityNodeProvider(view);
            default:
                return super.getAccessibilityNodeProvider(view);
        }
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0035  */
    @Override // y0.c
    public final void onInitializeAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        boolean z2;
        ViewPager viewPager;
        u3.a aVar;
        int i6 = this.f21854e;
        Object obj = this.f21855h;
        switch (i6) {
            case 1:
                super.onInitializeAccessibilityEvent(view, accessibilityEvent);
                accessibilityEvent.setClassName("androidx.viewpager.widget.ViewPager");
                u3.a aVar2 = ((ViewPager) obj).f3583k;
                if (aVar2 != null) {
                    z2 = aVar2.b() > 1;
                }
                accessibilityEvent.setScrollable(z2);
                if (accessibilityEvent.getEventType() == 4096 && (aVar = (viewPager = (ViewPager) obj).f3583k) != null) {
                    accessibilityEvent.setItemCount(aVar.b());
                    accessibilityEvent.setFromIndex(viewPager.f3584l);
                    accessibilityEvent.setToIndex(viewPager.f3584l);
                    break;
                }
                break;
            case 4:
                super.onInitializeAccessibilityEvent(view, accessibilityEvent);
                accessibilityEvent.setChecked(((CheckableImageButton) obj).isChecked());
                break;
            case 7:
                ((y0.c) obj).onInitializeAccessibilityEvent(view, accessibilityEvent);
                break;
            default:
                super.onInitializeAccessibilityEvent(view, accessibilityEvent);
                break;
        }
    }

    @Override // y0.c
    public final void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        AccessibilityNodeInfo accessibilityNodeInfo = gVar.f26202a;
        int i6 = this.f21854e;
        boolean z2 = false;
        int i10 = -1;
        Object obj = this.f21855h;
        switch (i6) {
            case 0:
                b0 b0Var = (b0) obj;
                b0Var.f21857j.onInitializeAccessibilityNodeInfo(view, gVar);
                RecyclerView recyclerView = b0Var.f21856i;
                int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
                k1 adapter = recyclerView.getAdapter();
                if (adapter instanceof androidx.preference.b) {
                    ((androidx.preference.b) adapter).c(childAdapterPosition);
                    break;
                }
                break;
            case 1:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                gVar.h("androidx.viewpager.widget.ViewPager");
                u3.a aVar = ((ViewPager) obj).f3583k;
                if (aVar != null && aVar.b() > 1) {
                    z2 = true;
                }
                gVar.l(z2);
                ViewPager viewPager = (ViewPager) obj;
                if (viewPager.canScrollHorizontally(1)) {
                    gVar.a(AppTransitionParams.TransitionParams.FLAG_SCALE);
                }
                if (viewPager.canScrollHorizontally(-1)) {
                    gVar.a(AppTransitionParams.TransitionParams.FLAG_CROP);
                }
                break;
            case 2:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                if (((j6.g) obj).f14878o) {
                    gVar.a(AppTransitionParams.TransitionParams.FLAG_WIDTH);
                    accessibilityNodeInfo.setDismissable(true);
                } else {
                    accessibilityNodeInfo.setDismissable(false);
                }
                break;
            case 3:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                MaterialButtonToggleGroup materialButtonToggleGroup = (MaterialButtonToggleGroup) obj;
                int i11 = MaterialButtonToggleGroup.f5071q;
                materialButtonToggleGroup.getClass();
                if (view instanceof MaterialButton) {
                    int i12 = 0;
                    for (int i13 = 0; i13 < materialButtonToggleGroup.getChildCount(); i13++) {
                        if (materialButtonToggleGroup.getChildAt(i13) == view) {
                            i10 = i12;
                        } else {
                            if ((materialButtonToggleGroup.getChildAt(i13) instanceof MaterialButton) && materialButtonToggleGroup.d(i13)) {
                                i12++;
                            }
                        }
                    }
                }
                gVar.j(y0.d(0, 1, i10, 1, ((MaterialButton) view).isChecked()));
                break;
            case 4:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                CheckableImageButton checkableImageButton = (CheckableImageButton) obj;
                gVar.g(checkableImageButton.f5223k);
                accessibilityNodeInfo.setChecked(checkableImageButton.isChecked());
                break;
            case 5:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                gVar.g(((NavigationMenuItemView) obj).D);
                break;
            case 6:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                gVar.a(AppTransitionParams.TransitionParams.FLAG_WIDTH);
                accessibilityNodeInfo.setDismissable(true);
                break;
            case 7:
                ((y0.c) obj).onInitializeAccessibilityNodeInfo(view, gVar);
                break;
            case 8:
                gi.k.m(view, "host");
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                gVar.k(((MinusOneSwitch) obj).getContext().getResources().getString(R.string.media_page_title));
                break;
            case 9:
                gi.k.m(view, "host");
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                accessibilityNodeInfo.getExtras().putCharSequence("AccessibilityNodeInfo.roleDescription", (String) obj);
                break;
            default:
                gi.k.m(view, "host");
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                gVar.b(new z0.f(16, ((Context) obj).getString(R.string.settings_remove)));
                break;
        }
    }

    @Override // y0.c
    public final void onPopulateAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        switch (this.f21854e) {
            case 7:
                ((y0.c) this.f21855h).onPopulateAccessibilityEvent(view, accessibilityEvent);
                break;
            default:
                super.onPopulateAccessibilityEvent(view, accessibilityEvent);
                break;
        }
    }

    @Override // y0.c
    public final boolean onRequestSendAccessibilityEvent(ViewGroup viewGroup, View view, AccessibilityEvent accessibilityEvent) {
        switch (this.f21854e) {
            case 7:
                return ((y0.c) this.f21855h).onRequestSendAccessibilityEvent(viewGroup, view, accessibilityEvent);
            default:
                return super.onRequestSendAccessibilityEvent(viewGroup, view, accessibilityEvent);
        }
    }

    @Override // y0.c
    public final boolean performAccessibilityAction(View view, int i6, Bundle bundle) {
        int i10 = this.f21854e;
        Object obj = this.f21855h;
        switch (i10) {
            case 0:
                return ((b0) obj).f21857j.performAccessibilityAction(view, i6, bundle);
            case 1:
                if (super.performAccessibilityAction(view, i6, bundle)) {
                    return true;
                }
                if (i6 == 4096) {
                    ViewPager viewPager = (ViewPager) obj;
                    if (viewPager.canScrollHorizontally(1)) {
                        viewPager.setCurrentItem(viewPager.f3584l + 1);
                        return true;
                    }
                } else if (i6 == 8192) {
                    ViewPager viewPager2 = (ViewPager) obj;
                    if (viewPager2.canScrollHorizontally(-1)) {
                        viewPager2.setCurrentItem(viewPager2.f3584l - 1);
                        return true;
                    }
                }
                return false;
            case 2:
                if (i6 == 1048576) {
                    j6.g gVar = (j6.g) obj;
                    if (gVar.f14878o) {
                        gVar.cancel();
                        return true;
                    }
                }
                return super.performAccessibilityAction(view, i6, bundle);
            case 3:
            case 4:
            case 5:
            default:
                return super.performAccessibilityAction(view, i6, bundle);
            case 6:
                if (i6 != 1048576) {
                    return super.performAccessibilityAction(view, i6, bundle);
                }
                ((x6.o) ((x6.m) obj)).a(3);
                return true;
            case 7:
                return ((y0.c) obj).performAccessibilityAction(view, i6, bundle);
        }
    }

    @Override // y0.c
    public final void sendAccessibilityEvent(View view, int i6) {
        switch (this.f21854e) {
            case 7:
                ((y0.c) this.f21855h).sendAccessibilityEvent(view, i6);
                break;
            default:
                super.sendAccessibilityEvent(view, i6);
                break;
        }
    }

    @Override // y0.c
    public final void sendAccessibilityEventUnchecked(View view, AccessibilityEvent accessibilityEvent) {
        switch (this.f21854e) {
            case 7:
                ((y0.c) this.f21855h).sendAccessibilityEventUnchecked(view, accessibilityEvent);
                break;
            default:
                super.sendAccessibilityEventUnchecked(view, accessibilityEvent);
                break;
        }
    }

    public a0(String str) {
        this.f21854e = 9;
        this.f21855h = str;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public a0() {
        this(new y0.c());
        this.f21854e = 7;
    }

    public a0(y0.c cVar) {
        this.f21854e = 7;
        this.f21855h = cVar;
    }
}
