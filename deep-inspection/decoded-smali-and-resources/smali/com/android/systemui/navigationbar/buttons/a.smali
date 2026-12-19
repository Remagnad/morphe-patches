.class public final synthetic Lcom/android/systemui/navigationbar/buttons/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;I)V
    .locals 0

    iput p2, p0, Lcom/android/systemui/navigationbar/buttons/a;->e:I

    iput-object p1, p0, Lcom/android/systemui/navigationbar/buttons/a;->h:Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/android/systemui/navigationbar/buttons/a;->e:I

    iget-object p0, p0, Lcom/android/systemui/navigationbar/buttons/a;->h:Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;->a(Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;)V

    return-void

    :goto_0
    invoke-static {p0}, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;->b(Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
