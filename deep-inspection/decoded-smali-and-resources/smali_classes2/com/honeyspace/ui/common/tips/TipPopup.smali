.class public final Lcom/honeyspace/ui/common/tips/TipPopup;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/tips/TipPopup$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/tips/TipPopup$Companion;

.field public static final DIRECTION_TOP_LEFT:I


# instance fields
.field private semTipPopup:Lcom/samsung/android/widget/SemTipPopup;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/tips/TipPopup$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/tips/TipPopup$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/tips/TipPopup;->Companion:Lcom/honeyspace/ui/common/tips/TipPopup$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    const-string v0, "parentView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/samsung/android/widget/SemTipPopup;

    invoke-direct {v0, p1}, Lcom/samsung/android/widget/SemTipPopup;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/tips/TipPopup;->semTipPopup:Lcom/samsung/android/widget/SemTipPopup;

    return-void
.end method


# virtual methods
.method public final dismiss(Z)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TipPopup;->semTipPopup:Lcom/samsung/android/widget/SemTipPopup;

    invoke-virtual {p0, p1}, Lcom/samsung/android/widget/SemTipPopup;->dismiss(Z)V

    return-void
.end method

.method public final isShowing()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TipPopup;->semTipPopup:Lcom/samsung/android/widget/SemTipPopup;

    invoke-virtual {p0}, Lcom/samsung/android/widget/SemTipPopup;->isShowing()Z

    move-result p0

    return p0
.end method

.method public final setAction(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TipPopup;->semTipPopup:Lcom/samsung/android/widget/SemTipPopup;

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/widget/SemTipPopup;->setAction(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final setExpanded(Z)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TipPopup;->semTipPopup:Lcom/samsung/android/widget/SemTipPopup;

    invoke-virtual {p0, p1}, Lcom/samsung/android/widget/SemTipPopup;->setExpanded(Z)V

    return-void
.end method

.method public final setMessage(Ljava/lang/CharSequence;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TipPopup;->semTipPopup:Lcom/samsung/android/widget/SemTipPopup;

    invoke-virtual {p0, p1}, Lcom/samsung/android/widget/SemTipPopup;->setMessage(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setTargetPosition(II)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TipPopup;->semTipPopup:Lcom/samsung/android/widget/SemTipPopup;

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/widget/SemTipPopup;->setTargetPosition(II)V

    return-void
.end method

.method public final show(I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TipPopup;->semTipPopup:Lcom/samsung/android/widget/SemTipPopup;

    invoke-virtual {p0, p1}, Lcom/samsung/android/widget/SemTipPopup;->show(I)V

    return-void
.end method
