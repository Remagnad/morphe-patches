.class public final synthetic Lcom/android/systemui/shared/rotation/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/android/systemui/shared/rotation/RotationButtonController;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/shared/rotation/RotationButtonController;I)V
    .locals 0

    iput p2, p0, Lcom/android/systemui/shared/rotation/c;->e:I

    iput-object p1, p0, Lcom/android/systemui/shared/rotation/c;->h:Lcom/android/systemui/shared/rotation/RotationButtonController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/android/systemui/shared/rotation/c;->e:I

    iget-object p0, p0, Lcom/android/systemui/shared/rotation/c;->h:Lcom/android/systemui/shared/rotation/RotationButtonController;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/android/systemui/shared/rotation/RotationButtonController;->d(Lcom/android/systemui/shared/rotation/RotationButtonController;)V

    return-void

    :pswitch_1
    invoke-static {p0}, Lcom/android/systemui/shared/rotation/RotationButtonController;->c(Lcom/android/systemui/shared/rotation/RotationButtonController;)V

    return-void

    :goto_0
    invoke-static {p0}, Lcom/android/systemui/shared/rotation/RotationButtonController;->a(Lcom/android/systemui/shared/rotation/RotationButtonController;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
