package w6;

import android.text.Editable;
import android.text.InputFilter;
import android.text.Selection;
import android.text.method.KeyListener;
import android.text.method.TransformationMethod;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import androidx.appcompat.widget.b3;
import androidx.emoji2.text.w;
import k.y;

/* JADX INFO: loaded from: classes.dex */
public class e implements y, androidx.customview.widget.c, androidx.customview.widget.d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static e f24680h;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24681e;

    public e() {
        this.f24681e = 22;
    }

    public static int a(int i6) {
        if (i6 < 8191) {
            return 13;
        }
        if (i6 < 32767) {
            return 15;
        }
        if (i6 < 65535) {
            return 16;
        }
        if (i6 < 262143) {
            return 18;
        }
        throw new IllegalArgumentException(b3.d("Can't represent a size of ", i6, " in Constraints"));
    }

    public static boolean e(InputConnection inputConnection, Editable editable, int i6, int i10, boolean z2) {
        int iMin;
        Object obj = androidx.emoji2.text.j.f1968i;
        if (editable == null || inputConnection == null || i6 < 0 || i10 < 0) {
            return false;
        }
        int selectionStart = Selection.getSelectionStart(editable);
        int selectionEnd = Selection.getSelectionEnd(editable);
        if (selectionStart == -1 || selectionEnd == -1 || selectionStart != selectionEnd) {
            return false;
        }
        if (z2) {
            int iMax = Math.max(i6, 0);
            int length = editable.length();
            if (selectionStart >= 0 && length >= selectionStart && iMax >= 0) {
                loop0: while (true) {
                    boolean z3 = false;
                    while (true) {
                        if (iMax == 0) {
                            break loop0;
                        }
                        selectionStart--;
                        if (selectionStart < 0) {
                            if (!z3) {
                                selectionStart = 0;
                                break loop0;
                            }
                            break;
                        }
                        char cCharAt = editable.charAt(selectionStart);
                        if (z3) {
                            if (Character.isHighSurrogate(cCharAt)) {
                                iMax--;
                            }
                        } else if (!Character.isSurrogate(cCharAt)) {
                            iMax--;
                        } else if (!Character.isHighSurrogate(cCharAt)) {
                            z3 = true;
                        }
                        selectionStart = -1;
                        break;
                    }
                }
            }
            selectionStart = -1;
            break;
            int iMax2 = Math.max(i10, 0);
            iMin = editable.length();
            if (selectionEnd >= 0 && iMin >= selectionEnd && iMax2 >= 0) {
                loop2: while (true) {
                    boolean z9 = false;
                    while (true) {
                        if (iMax2 != 0) {
                            if (selectionEnd >= iMin) {
                                if (!z9) {
                                    break loop2;
                                }
                                break loop2;
                            }
                            char cCharAt2 = editable.charAt(selectionEnd);
                            if (z9) {
                                if (Character.isLowSurrogate(cCharAt2)) {
                                    iMax2--;
                                    selectionEnd++;
                                }
                            } else if (!Character.isSurrogate(cCharAt2)) {
                                iMax2--;
                                selectionEnd++;
                            } else if (!Character.isLowSurrogate(cCharAt2)) {
                                selectionEnd++;
                                z9 = true;
                            }
                            iMin = -1;
                            break loop2;
                        }
                        iMin = selectionEnd;
                        break loop2;
                    }
                }
            }
            iMin = -1;
            break loop2;
            if (selectionStart == -1 || iMin == -1) {
                return false;
            }
        } else {
            selectionStart = Math.max(selectionStart - i6, 0);
            iMin = Math.min(selectionEnd + i10, editable.length());
        }
        w[] wVarArr = (w[]) editable.getSpans(selectionStart, iMin, w.class);
        if (wVarArr == null || wVarArr.length <= 0) {
            return false;
        }
        for (w wVar : wVarArr) {
            int spanStart = editable.getSpanStart(wVar);
            int spanEnd = editable.getSpanEnd(wVar);
            selectionStart = Math.min(spanStart, selectionStart);
            iMin = Math.max(spanEnd, iMin);
        }
        int iMax3 = Math.max(selectionStart, 0);
        int iMin2 = Math.min(iMin, editable.length());
        inputConnection.beginBatchEdit();
        editable.delete(iMax3, iMin2);
        inputConnection.endBatchEdit();
        return true;
    }

    public static a2.c j(a2.b bVar, a2.d dVar) {
        return new a2.c(5, bVar, dVar);
    }

    @Override // k.y
    public final void b(k.l lVar, boolean z2) {
    }

    public InputFilter[] c(InputFilter[] inputFilterArr) {
        return inputFilterArr;
    }

    public KeyListener d(KeyListener keyListener) {
        return keyListener;
    }

    public boolean f() {
        return false;
    }

    @Override // k.y
    public final boolean g(k.l lVar) {
        return false;
    }

    public boolean h() {
        return false;
    }

    public InputConnection i(InputConnection inputConnection, EditorInfo editorInfo) {
        return inputConnection;
    }

    public void k(boolean z2) {
    }

    public void l(boolean z2) {
    }

    public void m(boolean z2) {
    }

    public void n(boolean z2) {
    }

    public TransformationMethod o(TransformationMethod transformationMethod) {
        return transformationMethod;
    }

    public final String toString() {
        switch (this.f24681e) {
            case 4:
                return "Empty";
            default:
                return super.toString();
        }
    }

    public /* synthetic */ e(int i6) {
        this.f24681e = i6;
    }
}
