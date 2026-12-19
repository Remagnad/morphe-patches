package androidx.picker.widget;

import android.os.Bundle;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.EditText;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class x0 extends View.AccessibilityDelegate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2800a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f2801b;

    public /* synthetic */ x0(int i6, Object obj) {
        this.f2800a = i6;
        this.f2801b = obj;
    }

    @Override // android.view.View.AccessibilityDelegate
    public final void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo accessibilityNodeInfo) {
        int i6 = this.f2800a;
        Object obj = this.f2801b;
        switch (i6) {
            case 1:
                super.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
                EditText editText = ((a7.o) obj).f215b.getEditText();
                if (editText != null) {
                    accessibilityNodeInfo.setLabeledBy(editText);
                }
                break;
            case 2:
                super.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
                tj.d dVar = (tj.d) obj;
                accessibilityNodeInfo.addAction(new AccessibilityNodeInfo.AccessibilityAction(R.id.move_to_right, dVar.f23244h.getString(R.string.move_to_right)));
                accessibilityNodeInfo.addAction(new AccessibilityNodeInfo.AccessibilityAction(R.id.move_to_left, dVar.f23244h.getString(R.string.move_to_left)));
                break;
            case 3:
                super.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
                accessibilityNodeInfo.addAction(new AccessibilityNodeInfo.AccessibilityAction(16, ((tj.f) obj).f23254e.getResources().getString(R.string.delete)));
                break;
            default:
                super.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
                break;
        }
    }

    @Override // android.view.View.AccessibilityDelegate
    public final boolean performAccessibilityAction(View view, int i6, Bundle bundle) {
        int i10 = this.f2800a;
        Object obj = this.f2801b;
        switch (i10) {
            case 0:
                if (i6 == 16) {
                    e1 e1Var = (e1) obj;
                    e1Var.f2555e.selectAll();
                    e1Var.n0();
                }
                return super.performAccessibilityAction(view, i6, bundle);
            case 1:
            default:
                return super.performAccessibilityAction(view, i6, bundle);
            case 2:
                int iIntValue = ((Integer) view.getTag()).intValue();
                if (i6 == R.id.move_to_right) {
                    tj.d dVar = (tj.d) obj;
                    dVar.a(iIntValue, iIntValue + 1);
                    dVar.notifyDataSetChanged();
                } else {
                    if (i6 != R.id.move_to_left) {
                        return super.performAccessibilityAction(view, i6, bundle);
                    }
                    tj.d dVar2 = (tj.d) obj;
                    dVar2.a(iIntValue, iIntValue - 1);
                    dVar2.notifyDataSetChanged();
                }
                return true;
        }
    }
}
