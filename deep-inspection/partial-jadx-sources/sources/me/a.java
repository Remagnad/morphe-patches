package me;

import android.graphics.Point;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.honeypots.tasklist.presentation.layoutmanager.StackLayoutManager;
import kotlin.jvm.internal.k;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends k implements c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ StackLayoutManager f17865e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(StackLayoutManager stackLayoutManager) {
        super(1);
        this.f17865e = stackLayoutManager;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        RecentStyler.RecentStyleData recentStyleData = (RecentStyler.RecentStyleData) obj;
        gi.k.m(recentStyleData, "it");
        StackLayoutManager stackLayoutManager = this.f17865e;
        Point point = stackLayoutManager.f7311z;
        point.x = (int) recentStyleData.getTaskViewCoordinate().width();
        point.y = (int) recentStyleData.getTaskViewCoordinate().height();
        stackLayoutManager.A = (int) stackLayoutManager.w.getRecent().getValue().getTaskViewCoordinate().left;
        stackLayoutManager.u0();
        return n.f17980a;
    }
}
