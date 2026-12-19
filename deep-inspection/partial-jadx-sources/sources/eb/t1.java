package eb;

import android.content.res.Configuration;
import android.content.res.Resources;
import android.view.KeyEvent;
import android.view.View;
import android.widget.EditText;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class t1 implements View.OnKeyListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9565e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f9566h;

    public /* synthetic */ t1(int i6, Object obj) {
        this.f9565e = i6;
        this.f9566h = obj;
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
        Resources resources;
        Configuration configuration;
        boolean zD;
        Resources resources2;
        Configuration configuration2;
        int i10 = this.f9565e;
        Object obj = this.f9566h;
        switch (i10) {
            case 0:
                u1 u1Var = (u1) obj;
                gi.k.m(u1Var, "this$0");
                boolean z2 = false;
                if (keyEvent.getAction() == 1) {
                    return false;
                }
                switch (i6) {
                    case 19:
                    case 20:
                    case 21:
                    case 22:
                        fb.f keyAction = u1Var.getKeyAction();
                        gi.k.l(view, "view");
                        keyAction.getClass();
                        View view2 = keyAction.f10958d;
                        switch (i6) {
                            case 19:
                                fb.h hVar = (fb.h) keyAction;
                                switch (hVar.f10959e) {
                                    case 0:
                                        EditText editText = hVar.f10955a;
                                        if (editText == null) {
                                            return true;
                                        }
                                        editText.requestFocus();
                                        return true;
                                    default:
                                        return true;
                                }
                            case 20:
                                fb.h hVar2 = (fb.h) keyAction;
                                int i11 = hVar2.f10959e;
                                View view3 = hVar2.f10958d;
                                switch (i11) {
                                    case 0:
                                        if (!gi.k.d(view, hVar2.f10955a)) {
                                            if (view3 == null) {
                                                return true;
                                            }
                                            view3.requestFocus();
                                            return true;
                                        }
                                        View view4 = hVar2.f10956b;
                                        if (view4 != null) {
                                            view4.requestFocus();
                                            return true;
                                        }
                                        View view5 = hVar2.f10957c;
                                        if (view5 != null) {
                                            view5.requestFocus();
                                            return true;
                                        }
                                        if (view3 == null) {
                                            return true;
                                        }
                                        view3.requestFocus();
                                        return true;
                                    default:
                                        if (view3 == null) {
                                            return true;
                                        }
                                        view3.requestFocus();
                                        return true;
                                }
                            case 21:
                                boolean z3 = (view2 == null || (resources = view2.getResources()) == null || (configuration = resources.getConfiguration()) == null || configuration.getLayoutDirection() != 1) ? false : true;
                                fb.h hVar3 = (fb.h) keyAction;
                                int i12 = hVar3.f10959e;
                                View view6 = hVar3.f10956b;
                                EditText editText2 = hVar3.f10955a;
                                View view7 = hVar3.f10957c;
                                if (z3) {
                                    switch (i12) {
                                        case 0:
                                            if (!gi.k.d(view, view6)) {
                                                if (gi.k.d(view, editText2)) {
                                                    return editText2 != null && editText2.getSelectionStart() == 0;
                                                }
                                                return true;
                                            }
                                            if (view7 == null) {
                                                return true;
                                            }
                                            view7.requestFocus();
                                            return true;
                                        default:
                                            if (gi.k.d(view, view6)) {
                                                if (view7 == null) {
                                                    return true;
                                                }
                                                view7.requestFocus();
                                                return true;
                                            }
                                            if (!gi.k.d(view, editText2)) {
                                                return true;
                                            }
                                            if (editText2 != null && editText2.getSelectionStart() == 0) {
                                                if (view6 != null) {
                                                    view6.requestFocus();
                                                } else if (view7 != null) {
                                                    view7.requestFocus();
                                                }
                                            }
                                            return editText2 != null && editText2.getSelectionStart() == 0;
                                    }
                                }
                                switch (i12) {
                                    case 0:
                                        if (gi.k.d(view, view6)) {
                                            if (editText2 == null) {
                                                return true;
                                            }
                                            editText2.requestFocus();
                                            return true;
                                        }
                                        if (!gi.k.d(view, view7)) {
                                            if (gi.k.d(view, editText2)) {
                                                return editText2 != null && editText2.getSelectionStart() == 0;
                                            }
                                            return true;
                                        }
                                        if (view6 != null) {
                                            view6.requestFocus();
                                            return true;
                                        }
                                        if (editText2 == null) {
                                            return true;
                                        }
                                        editText2.requestFocus();
                                        return true;
                                    default:
                                        if (gi.k.d(view, view6)) {
                                            if (editText2 == null) {
                                                return true;
                                            }
                                            editText2.requestFocus();
                                            return true;
                                        }
                                        if (!gi.k.d(view, view7)) {
                                            if (gi.k.d(view, editText2)) {
                                                return editText2 != null && editText2.getSelectionStart() == 0;
                                            }
                                            return true;
                                        }
                                        if (view6 != null) {
                                            view6.requestFocus();
                                            return true;
                                        }
                                        if (editText2 == null) {
                                            return true;
                                        }
                                        editText2.requestFocus();
                                        return true;
                                }
                            case 22:
                                if (view2 != null && (resources2 = view2.getResources()) != null && (configuration2 = resources2.getConfiguration()) != null && configuration2.getLayoutDirection() == 1) {
                                    z2 = true;
                                }
                                fb.h hVar4 = (fb.h) keyAction;
                                int i13 = hVar4.f10959e;
                                View view8 = hVar4.f10956b;
                                EditText editText3 = hVar4.f10955a;
                                View view9 = hVar4.f10957c;
                                if (!z2) {
                                    switch (i13) {
                                        case 0:
                                            if (gi.k.d(view, view8)) {
                                                if (view9 == null) {
                                                    return true;
                                                }
                                                view9.requestFocus();
                                                return true;
                                            }
                                            if (!gi.k.d(view, editText3)) {
                                                return true;
                                            }
                                            zD = gi.k.d(editText3 != null ? Integer.valueOf(editText3.getSelectionStart()) : null, editText3 != null ? Integer.valueOf(editText3.length()) : null);
                                            break;
                                            break;
                                        default:
                                            if (gi.k.d(view, view8)) {
                                                if (view9 == null) {
                                                    return true;
                                                }
                                                view9.requestFocus();
                                                return true;
                                            }
                                            if (!gi.k.d(view, editText3)) {
                                                return true;
                                            }
                                            if (gi.k.d(editText3 != null ? Integer.valueOf(editText3.getSelectionStart()) : null, editText3 != null ? Integer.valueOf(editText3.length()) : null)) {
                                                if (view8 != null) {
                                                    view8.requestFocus();
                                                } else if (view9 != null) {
                                                    view9.requestFocus();
                                                }
                                            }
                                            zD = gi.k.d(editText3 != null ? Integer.valueOf(editText3.getSelectionStart()) : null, editText3 != null ? Integer.valueOf(editText3.length()) : null);
                                            break;
                                            break;
                                    }
                                } else {
                                    switch (i13) {
                                        case 0:
                                            if (gi.k.d(view, view9)) {
                                                if (view8 != null) {
                                                    view8.requestFocus();
                                                    return true;
                                                }
                                                if (editText3 == null) {
                                                    return true;
                                                }
                                                editText3.requestFocus();
                                                return true;
                                            }
                                            if (gi.k.d(view, view8)) {
                                                if (editText3 == null) {
                                                    return true;
                                                }
                                                editText3.requestFocus();
                                                return true;
                                            }
                                            if (!gi.k.d(view, editText3)) {
                                                return true;
                                            }
                                            zD = gi.k.d(editText3 != null ? Integer.valueOf(editText3.getSelectionStart()) : null, editText3 != null ? Integer.valueOf(editText3.length()) : null);
                                            break;
                                            break;
                                        default:
                                            if (gi.k.d(view, view8)) {
                                                if (editText3 == null) {
                                                    return true;
                                                }
                                                editText3.requestFocus();
                                                return true;
                                            }
                                            if (gi.k.d(view, view9)) {
                                                if (view8 != null) {
                                                    view8.requestFocus();
                                                    return true;
                                                }
                                                if (editText3 == null) {
                                                    return true;
                                                }
                                                editText3.requestFocus();
                                                return true;
                                            }
                                            if (!gi.k.d(view, editText3)) {
                                                return true;
                                            }
                                            zD = gi.k.d(editText3 != null ? Integer.valueOf(editText3.getSelectionStart()) : null, editText3 != null ? Integer.valueOf(editText3.length()) : null);
                                            break;
                                            break;
                                    }
                                }
                                return zD;
                            default:
                                return false;
                        }
                    default:
                        return false;
                }
            case 1:
                rk.b bVar = (rk.b) obj;
                int i14 = rk.b.f21789n;
                gi.k.m(bVar, "this$0");
                gi.k.l(keyEvent, "event");
                return bVar.f21795l.a(bVar, i6, keyEvent);
            default:
                rk.f fVar = (rk.f) obj;
                int i15 = rk.f.f21804p;
                gi.k.m(fVar, "this$0");
                gi.k.l(keyEvent, "event");
                return fVar.f21809k.a(fVar, i6, keyEvent);
        }
    }
}
