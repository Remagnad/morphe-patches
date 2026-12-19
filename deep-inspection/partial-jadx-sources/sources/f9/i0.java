package f9;

import android.util.Log;
import com.netflix.partner.INetflixPartnerCallback;
import com.netflix.partner.NetflixPartnerRecoResults;
import com.netflix.partner.NetflixPartnerSearchResults;
import com.netflix.partner.PartnerRecoObj;
import com.netflix.partner.PartnerVideoObj;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class i0 extends INetflixPartnerCallback.Stub {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l0 f10568e;

    public i0(l0 l0Var) {
        this.f10568e = l0Var;
    }

    @Override // com.netflix.partner.INetflixPartnerCallback
    public final void onRecommendationComplete(NetflixPartnerRecoResults netflixPartnerRecoResults) {
        ArrayList<PartnerRecoObj> arrayList;
        ArrayList<PartnerRecoObj> arrayList2;
        l0 l0Var = this.f10568e;
        if (netflixPartnerRecoResults != null && (arrayList2 = netflixPartnerRecoResults.videoList) != null && arrayList2.size() > 0) {
            l0Var.f10624i = netflixPartnerRecoResults;
        }
        String str = l0Var.f10617b;
        Integer numValueOf = null;
        Integer numValueOf2 = netflixPartnerRecoResults != null ? Integer.valueOf(netflixPartnerRecoResults.status) : null;
        if (netflixPartnerRecoResults != null && (arrayList = netflixPartnerRecoResults.videoList) != null) {
            numValueOf = Integer.valueOf(arrayList.size());
        }
        Log.i(str, "onRecommendationComplete status: " + numValueOf2 + " " + numValueOf);
        g0 g0Var = l0Var.f10621f;
        if (g0Var != null) {
            g0Var.onRecommendationComplete(netflixPartnerRecoResults);
        }
    }

    @Override // com.netflix.partner.INetflixPartnerCallback
    public final void onSearchComplete(NetflixPartnerSearchResults netflixPartnerSearchResults) {
        ArrayList<PartnerVideoObj> arrayList;
        l0 l0Var = this.f10568e;
        String str = l0Var.f10617b;
        Integer numValueOf = null;
        Integer numValueOf2 = netflixPartnerSearchResults != null ? Integer.valueOf(netflixPartnerSearchResults.status) : null;
        if (netflixPartnerSearchResults != null && (arrayList = netflixPartnerSearchResults.videoList) != null) {
            numValueOf = Integer.valueOf(arrayList.size());
        }
        Log.i(str, "onSearchComplete status: " + numValueOf2 + " " + numValueOf);
        g0 g0Var = l0Var.f10621f;
        if (g0Var != null) {
            g0Var.onSearchComplete(netflixPartnerSearchResults);
        }
    }
}
