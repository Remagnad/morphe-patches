package com.netflix.partner;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class NetflixPartnerSearchResults implements Parcelable {
    public static final Parcelable.Creator<NetflixPartnerSearchResults> CREATOR = new Parcelable.Creator<NetflixPartnerSearchResults>() { // from class: com.netflix.partner.NetflixPartnerSearchResults.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public NetflixPartnerSearchResults createFromParcel(Parcel parcel) {
            return new NetflixPartnerSearchResults(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public NetflixPartnerSearchResults[] newArray(int i6) {
            return new NetflixPartnerSearchResults[i6];
        }
    };
    public static final int NFLX_DEVICE_NOT_AUTHORIZED = -1;
    public static final int NFLX_DEVICE_NOT_AUTHORIZED_SAFETY_NET_FAIL = -8;
    public static final int NFLX_MOUDULE_NOT_PRESENT = -7;
    public static final int NFLX_NETWORK_ERROR = -3;
    public static final int NFLX_OK = 0;
    public static final int NFLX_PREV_REQ_IN_PROCESS = -9;
    public static final int NFLX_SERVICE_DISCONNECTED = -5;
    public static final int NFLX_SERVICE_NOT_READY = -6;
    public static final int NFLX_UNKNOWN = -4;
    public static final int NFLX_USER_NOT_AUTHORIZED = -2;
    public String resultsTitle;
    public int status;
    public ArrayList<PartnerVideoObj> videoList;

    public NetflixPartnerSearchResults(Parcel parcel) {
        this.videoList = new ArrayList<>();
        this.resultsTitle = parcel.readString();
        this.status = parcel.readInt();
        this.videoList = parcel.createTypedArrayList(PartnerVideoObj.CREATOR);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        parcel.writeString(this.resultsTitle);
        parcel.writeInt(this.status);
        parcel.writeTypedList(this.videoList);
    }

    public NetflixPartnerSearchResults(int i6, List<PartnerVideoObj> list) {
        this.videoList = new ArrayList<>();
        this.status = i6;
        for (PartnerVideoObj partnerVideoObj : list) {
            this.videoList.add(new PartnerVideoObj(partnerVideoObj.boxartImageUrl, partnerVideoObj.deeplinkUrl, partnerVideoObj.title));
        }
    }

    public NetflixPartnerSearchResults(int i6) {
        this.videoList = new ArrayList<>();
        this.status = i6;
    }

    public NetflixPartnerSearchResults() {
        this.videoList = new ArrayList<>();
    }
}
