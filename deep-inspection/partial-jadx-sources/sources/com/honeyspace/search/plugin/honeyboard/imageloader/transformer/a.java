package com.honeyspace.search.plugin.honeyboard.imageloader.transformer;

import android.graphics.ImageDecoder;
import android.graphics.Rect;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements ImageDecoder.OnHeaderDecodedListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6310a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Rect f6311b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f6312c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f6313d;

    public /* synthetic */ a(Rect rect, int i6, int i10, int i11) {
        this.f6310a = i11;
        this.f6311b = rect;
        this.f6312c = i6;
        this.f6313d = i10;
    }

    @Override // android.graphics.ImageDecoder.OnHeaderDecodedListener
    public final void onHeaderDecoded(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        int i6;
        switch (this.f6310a) {
            case 0:
                ImageUriTransformer.getBitmapByDecoder$lambda$4(this.f6311b, this.f6312c, this.f6313d, imageDecoder, imageInfo, source);
                break;
            default:
                Rect rect = this.f6311b;
                if (rect != null) {
                    imageDecoder.setCrop(rect);
                } else {
                    int i10 = this.f6312c;
                    if (i10 > 0 && (i6 = this.f6313d) > 0) {
                        imageDecoder.setTargetSize(i10, i6);
                    }
                }
                imageDecoder.setAllocator(1);
                break;
        }
    }
}
