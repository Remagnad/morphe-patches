package f9;

import com.netflix.partner.NetflixPartnerRecoResults;
import com.netflix.partner.NetflixPartnerSearchResults;

/* JADX INFO: loaded from: classes.dex */
public interface g0 {
    void onRecommendationComplete(NetflixPartnerRecoResults netflixPartnerRecoResults);

    void onSearchComplete(NetflixPartnerSearchResults netflixPartnerSearchResults);
}
