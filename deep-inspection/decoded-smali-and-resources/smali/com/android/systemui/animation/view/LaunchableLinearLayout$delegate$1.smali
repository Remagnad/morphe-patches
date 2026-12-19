.class final Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/animation/view/LaunchableLinearLayout;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/animation/view/LaunchableLinearLayout;


# direct methods
.method public constructor <init>(Lcom/android/systemui/animation/view/LaunchableLinearLayout;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;->this$0:Lcom/android/systemui/animation/view/LaunchableLinearLayout;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;->invoke(I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(I)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/android/systemui/animation/view/LaunchableLinearLayout$delegate$1;->this$0:Lcom/android/systemui/animation/view/LaunchableLinearLayout;

    invoke-static {p0, p1}, Lcom/android/systemui/animation/view/LaunchableLinearLayout;->access$setVisibility$s1127291599(Lcom/android/systemui/animation/view/LaunchableLinearLayout;I)V

    return-void
.end method
