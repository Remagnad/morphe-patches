package androidx.recyclerview.widget;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.util.TypedValue;

/* JADX INFO: loaded from: classes.dex */
public final class i1 extends Handler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3254a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i1(RecyclerView recyclerView, Looper looper) {
        super(looper);
        this.f3254a = recyclerView;
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        int i6;
        int i10;
        int i11;
        if (message.what != 0) {
            return;
        }
        RecyclerView recyclerView = this.f3254a;
        if (recyclerView.mAdapter == null) {
            Log.e("SeslRecyclerView", "No adapter attached; skipping MSG_HOVERSCROLL_MOVE");
            return;
        }
        recyclerView.mHoverRecognitionCurrentTime = System.currentTimeMillis();
        recyclerView.mHoverRecognitionDurationTime = (recyclerView.mHoverRecognitionCurrentTime - recyclerView.mHoverRecognitionStartTime) / 1000;
        if (!recyclerView.mIsPenHovered || recyclerView.mHoverRecognitionCurrentTime - recyclerView.mHoverScrollStartTime >= recyclerView.mHoverScrollTimeInterval) {
            if (!recyclerView.mIsPenPressed || recyclerView.mHoverRecognitionCurrentTime - recyclerView.mHoverScrollStartTime >= recyclerView.mPenDragScrollTimeInterval) {
                if (recyclerView.mIsPenHovered && !recyclerView.mIsSendHoverScrollState) {
                    if (recyclerView.mScrollListener != null) {
                        recyclerView.mHoverScrollStateForListener = 1;
                        recyclerView.mScrollListener.a(recyclerView, 1);
                    }
                    recyclerView.mIsSendHoverScrollState = true;
                }
                boolean zI = recyclerView.mLayout.i();
                boolean zH = recyclerView.mLayout.h();
                boolean z2 = recyclerView.mLayout.E() == 1;
                boolean zCanScrollDown = recyclerView.canScrollDown();
                boolean zCanScrollUp = recyclerView.canScrollUp();
                recyclerView.mHoverScrollSpeed = (int) (TypedValue.applyDimension(1, RecyclerView.HOVERSCROLL_SPEED, recyclerView.mContext.getResources().getDisplayMetrics()) + 0.5f);
                if (recyclerView.mHoverRecognitionDurationTime > 2 && recyclerView.mHoverRecognitionDurationTime < 4) {
                    recyclerView.mHoverScrollSpeed += (int) (((double) recyclerView.mHoverScrollSpeed) * 0.1d);
                } else if (recyclerView.mHoverRecognitionDurationTime >= 4 && recyclerView.mHoverRecognitionDurationTime < 5) {
                    recyclerView.mHoverScrollSpeed += (int) (((double) recyclerView.mHoverScrollSpeed) * 0.2d);
                } else if (recyclerView.mHoverRecognitionDurationTime >= 5) {
                    recyclerView.mHoverScrollSpeed += (int) (((double) recyclerView.mHoverScrollSpeed) * 0.3d);
                }
                if (recyclerView.mHoverScrollDirection == 2) {
                    i6 = (zH && z2) ? recyclerView.mHoverScrollSpeed * 1 : recyclerView.mHoverScrollSpeed * (-1);
                    if ((recyclerView.mPenTrackedChild == null && recyclerView.mCloseChildByBottom != null) || (recyclerView.mOldHoverScrollDirection != recyclerView.mHoverScrollDirection && recyclerView.mIsCloseChildSetted)) {
                        recyclerView.mPenTrackedChild = recyclerView.mCloseChildByBottom;
                        recyclerView.mPenDistanceFromTrackedChildTop = recyclerView.mDistanceFromCloseChildBottom;
                        recyclerView.mPenTrackedChildPosition = recyclerView.mCloseChildPositionByBottom;
                        recyclerView.mOldHoverScrollDirection = recyclerView.mHoverScrollDirection;
                        recyclerView.mIsCloseChildSetted = true;
                    }
                } else {
                    i6 = (zH && z2) ? recyclerView.mHoverScrollSpeed * (-1) : recyclerView.mHoverScrollSpeed * 1;
                    if ((recyclerView.mPenTrackedChild == null && recyclerView.mCloseChildByTop != null) || (recyclerView.mOldHoverScrollDirection != recyclerView.mHoverScrollDirection && recyclerView.mIsCloseChildSetted)) {
                        recyclerView.mPenTrackedChild = recyclerView.mCloseChildByTop;
                        recyclerView.mPenDistanceFromTrackedChildTop = recyclerView.mDistanceFromCloseChildTop;
                        recyclerView.mPenTrackedChildPosition = recyclerView.mCloseChildPositionByTop;
                        recyclerView.mOldHoverScrollDirection = recyclerView.mHoverScrollDirection;
                        recyclerView.mIsCloseChildSetted = true;
                    }
                }
                if (recyclerView.getChildAt(recyclerView.getChildCount() - 1) == null) {
                    return;
                }
                if ((i6 < 0 && zCanScrollUp) || (i6 > 0 && zCanScrollDown)) {
                    recyclerView.startNestedScroll(zH ? 1 : 2, 1);
                    RecyclerView recyclerView2 = this.f3254a;
                    if (zH) {
                        i10 = z2 ? -i6 : i6;
                    } else {
                        i10 = 0;
                    }
                    if (recyclerView2.dispatchNestedPreScroll(i10, zI ? i6 : 0, null, null, 1)) {
                        recyclerView.adjustNestedScrollRangeBy(i6);
                    } else {
                        if (zH) {
                            i11 = z2 ? -i6 : i6;
                        } else {
                            i11 = 0;
                        }
                        if (!zI) {
                            i6 = 0;
                        }
                        recyclerView.scrollByInternal(i11, i6, null, 0);
                        recyclerView.setScrollState(1);
                        if (recyclerView.mIsLongPressMultiSelection) {
                            recyclerView.updateLongPressMultiSelection(recyclerView.mPenDragEndX, recyclerView.mPenDragEndY, false);
                        }
                    }
                    recyclerView.mHoverHandler.sendEmptyMessageDelayed(0, 0L);
                    return;
                }
                int overScrollMode = recyclerView.getOverScrollMode();
                boolean z3 = overScrollMode == 0 || (overScrollMode == 1 && !recyclerView.contentFits());
                if (z3 && !recyclerView.mIsHoverOverscrolled) {
                    if (zH) {
                        recyclerView.ensureLeftGlow();
                        recyclerView.ensureRightGlow();
                    } else {
                        recyclerView.ensureTopGlow();
                        recyclerView.ensureBottomGlow();
                    }
                    if (recyclerView.mHoverScrollDirection == 2) {
                        if (zH) {
                            recyclerView.mLeftGlow.onAbsorb(10000);
                            if (!recyclerView.mRightGlow.isFinished()) {
                                recyclerView.mRightGlow.onRelease();
                            }
                        } else {
                            recyclerView.mTopGlow.onAbsorb(10000);
                            if (!recyclerView.mBottomGlow.isFinished()) {
                                recyclerView.mBottomGlow.onRelease();
                            }
                        }
                    } else if (recyclerView.mHoverScrollDirection == 1) {
                        if (zH) {
                            recyclerView.mRightGlow.onAbsorb(10000);
                            if (!recyclerView.mLeftGlow.isFinished()) {
                                recyclerView.mLeftGlow.onRelease();
                            }
                        } else {
                            recyclerView.mBottomGlow.onAbsorb(10000);
                            recyclerView.setupGoToTop(1);
                            recyclerView.autoHide(1);
                            if (!recyclerView.mTopGlow.isFinished()) {
                                recyclerView.mTopGlow.onRelease();
                            }
                        }
                    }
                    recyclerView.invalidate();
                    recyclerView.mIsHoverOverscrolled = true;
                }
                if (recyclerView.mScrollState == 1) {
                    recyclerView.setScrollState(0);
                }
                if (z3 || recyclerView.mIsHoverOverscrolled) {
                    return;
                }
                recyclerView.mIsHoverOverscrolled = true;
            }
        }
    }
}
