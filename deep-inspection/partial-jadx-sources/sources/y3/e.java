package y3;

import androidx.window.extensions.embedding.ActivityStack;
import androidx.window.extensions.embedding.SplitAttributes;
import androidx.window.extensions.embedding.SplitInfo;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f25923b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f25922a = x3.b.a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d f25924c = new d(this);

    public e(j4.c cVar) {
        this.f25923b = new c(this, cVar);
    }

    public static t c(SplitAttributes splitAttributes) {
        s sVarX;
        q qVar;
        p pVar = new p();
        SplitAttributes.SplitType.RatioSplitType splitType = splitAttributes.getSplitType();
        gi.k.l(splitType, "splitAttributes.splitType");
        if (splitType instanceof SplitAttributes.SplitType.HingeSplitType) {
            sVarX = s.f25955e;
        } else if (splitType instanceof SplitAttributes.SplitType.ExpandContainersSplitType) {
            sVarX = s.f25953c;
        } else {
            if (!(splitType instanceof SplitAttributes.SplitType.RatioSplitType)) {
                throw new IllegalArgumentException("Unknown split type: " + splitType);
            }
            s sVar = s.f25953c;
            sVarX = oc.a.x(splitType.getRatio());
        }
        pVar.c(sVarX);
        int layoutDirection = splitAttributes.getLayoutDirection();
        if (layoutDirection == 0) {
            qVar = q.f25947c;
        } else if (layoutDirection == 1) {
            qVar = q.f25948d;
        } else if (layoutDirection == 3) {
            qVar = q.f25946b;
        } else if (layoutDirection == 4) {
            qVar = q.f25949e;
        } else {
            if (layoutDirection != 5) {
                throw new IllegalArgumentException(android.support.v4.media.e.l("Unknown layout direction: ", layoutDirection));
            }
            qVar = q.f25950f;
        }
        pVar.b(qVar);
        return pVar.a();
    }

    public final ArrayList a(List list) {
        gi.k.m(list, "splitInfoList");
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(b((SplitInfo) it.next()));
        }
        return arrayList;
    }

    public final v b(SplitInfo splitInfo) {
        int i6 = this.f25922a;
        if (i6 == 1) {
            this.f25923b.getClass();
            return c.f(splitInfo);
        }
        if (i6 == 2) {
            return this.f25924c.e(splitInfo);
        }
        ActivityStack primaryActivityStack = splitInfo.getPrimaryActivityStack();
        gi.k.l(primaryActivityStack, "splitInfo.primaryActivityStack");
        ActivityStack secondaryActivityStack = splitInfo.getSecondaryActivityStack();
        gi.k.l(secondaryActivityStack, "splitInfo.secondaryActivityStack");
        List activities = primaryActivityStack.getActivities();
        gi.k.l(activities, "primaryActivityStack.activities");
        b bVar = new b(activities, primaryActivityStack.isEmpty());
        List activities2 = secondaryActivityStack.getActivities();
        gi.k.l(activities2, "secondaryActivityStack.activities");
        b bVar2 = new b(activities2, secondaryActivityStack.isEmpty());
        SplitAttributes splitAttributes = splitInfo.getSplitAttributes();
        gi.k.l(splitAttributes, "splitInfo.splitAttributes");
        return new v(bVar, bVar2, c(splitAttributes));
    }
}
