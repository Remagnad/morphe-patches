.class final Lcom/android/systemui/animation/ViewRootSync$synchronizeNextDraw$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/animation/ViewRootSync;->synchronizeNextDraw(Landroid/view/View;Landroid/view/View;Lum/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $then:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/systemui/animation/ViewRootSync$synchronizeNextDraw$1;->$then:Lum/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/ViewRootSync$synchronizeNextDraw$1;->$then:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method
