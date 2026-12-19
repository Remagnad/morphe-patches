package v8;

import android.database.Cursor;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.database.entity.IconData;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.ui.common.data.SharedDataConstants;
import f3.l0;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class w extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24362e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f24363h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f24364i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ComponentKey f24365j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f24366k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(boolean z2, i0 i0Var, ComponentKey componentKey, boolean z3, Continuation continuation) {
        super(2, continuation);
        this.f24363h = z2;
        this.f24364i = i0Var;
        this.f24365j = componentKey;
        this.f24366k = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w(this.f24363h, this.f24364i, this.f24365j, this.f24366k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((w) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:47:0x014e  */
    /* JADX WARN: Code duplicated, block: B:55:0x016c  */
    /* JADX WARN: Code duplicated, block: B:57:0x0170  */
    /* JADX WARN: Code duplicated, block: B:59:0x017c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:61:0x0181  */
    /* JADX WARN: Code duplicated, block: B:63:0x018d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:66:0x0162 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objA;
        IconData iconData;
        Object objW;
        Object objX;
        IconAndLabel iconAndLabel;
        i0 i0Var;
        LinkedHashMap linkedHashMap;
        ComponentKey componentKey;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24362e;
        if (i6 == 0) {
            uh.a.l0(obj);
            if (this.f24363h) {
                w8.o oVarS = this.f24364i.f24301h.s();
                String strFlattenToShortString = this.f24365j.getComponentName().flattenToShortString();
                gi.k.l(strFlattenToShortString, "componentKey.componentName.flattenToShortString()");
                int userId = this.f24365j.getUserId();
                oVarS.getClass();
                l0 l0VarY = l0.Y(2, "SELECT * FROM icon WHERE component_name = ? AND profile_id = ?");
                l0VarY.i(1, strFlattenToShortString);
                l0VarY.x(2, userId);
                f3.d0 d0Var = oVarS.f24877a;
                d0Var.b();
                Cursor cursorT = zn.a.T(d0Var, l0VarY);
                try {
                    int iU = xn.s.u(cursorT, "component_name");
                    int iU2 = xn.s.u(cursorT, "profile_id");
                    int iU3 = xn.s.u(cursorT, "last_updated");
                    int iU4 = xn.s.u(cursorT, "version");
                    int iU5 = xn.s.u(cursorT, ParserConstants.ATTR_ICON);
                    int iU6 = xn.s.u(cursorT, "icon_color");
                    int iU7 = xn.s.u(cursorT, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU8 = xn.s.u(cursorT, "system_state");
                    int iU9 = xn.s.u(cursorT, "theme");
                    iconData = null;
                    if (cursorT.moveToFirst()) {
                        String string = cursorT.isNull(iU) ? null : cursorT.getString(iU);
                        int i10 = cursorT.getInt(iU2);
                        long j10 = cursorT.getLong(iU3);
                        long j11 = cursorT.getLong(iU4);
                        byte[] blob = cursorT.isNull(iU5) ? null : cursorT.getBlob(iU5);
                        oVarS.f24879c.getClass();
                        iconData = new IconData(string, i10, j10, j11, oc.a.A(blob), cursorT.getInt(iU6), cursorT.isNull(iU7) ? null : cursorT.getString(iU7), cursorT.isNull(iU8) ? null : cursorT.getString(iU8), cursorT.isNull(iU9) ? null : cursorT.getString(iU9));
                    }
                    cursorT.close();
                    l0VarY.Z();
                } catch (Throwable th2) {
                    cursorT.close();
                    l0VarY.Z();
                    throw th2;
                }
            } else {
                w8.o oVarS2 = this.f24364i.f24301h.s();
                String strFlattenToShortString2 = this.f24365j.getComponentName().flattenToShortString();
                gi.k.l(strFlattenToShortString2, "componentKey.componentName.flattenToShortString()");
                int userId2 = this.f24365j.getUserId();
                this.f24362e = 1;
                objA = oVarS2.a(userId2, strFlattenToShortString2, this);
                if (objA == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            if (iconData != null) {
                iconAndLabel = new IconAndLabel(iconData.getIcon(), iconData.getLabel());
                i0Var = this.f24364i;
                linkedHashMap = i0Var.f24308o;
                componentKey = this.f24365j;
                synchronized (linkedHashMap) {
                    i0Var.f24308o.put(componentKey, iconAndLabel);
                }
                return iconAndLabel;
            }
            if (this.f24366k) {
                i0 i0Var2 = this.f24364i;
                ComponentKey componentKey2 = this.f24365j;
                this.f24362e = 2;
                objX = i0Var2.x(componentKey2);
                if (objX == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return (IconAndLabel) objX;
            }
            i0 i0Var3 = this.f24364i;
            ComponentKey componentKey3 = this.f24365j;
            this.f24362e = 3;
            objW = i0Var3.w(componentKey3, this);
            if (objW == coroutine_suspended) {
                return coroutine_suspended;
            }
            return (IconAndLabel) objW;
        }
        if (i6 != 1) {
            if (i6 == 2) {
                uh.a.l0(obj);
                objX = obj;
                return (IconAndLabel) objX;
            }
            if (i6 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            objW = obj;
            return (IconAndLabel) objW;
        }
        uh.a.l0(obj);
        objA = obj;
        iconData = (IconData) objA;
        if (iconData != null) {
            iconAndLabel = new IconAndLabel(iconData.getIcon(), iconData.getLabel());
            i0Var = this.f24364i;
            linkedHashMap = i0Var.f24308o;
            componentKey = this.f24365j;
            synchronized (linkedHashMap) {
                i0Var.f24308o.put(componentKey, iconAndLabel);
                return iconAndLabel;
            }
        }
        if (this.f24366k) {
            i0 i0Var4 = this.f24364i;
            ComponentKey componentKey4 = this.f24365j;
            this.f24362e = 2;
            objX = i0Var4.x(componentKey4);
            if (objX == coroutine_suspended) {
                return coroutine_suspended;
            }
            return (IconAndLabel) objX;
        }
        i0 i0Var5 = this.f24364i;
        ComponentKey componentKey5 = this.f24365j;
        this.f24362e = 3;
        objW = i0Var5.w(componentKey5, this);
        if (objW == coroutine_suspended) {
            return coroutine_suspended;
        }
        return (IconAndLabel) objW;
    }
}
