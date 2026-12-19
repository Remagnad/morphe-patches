.class public final Lhl/b;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;I)V
    .locals 0

    iput p2, p0, Lhl/b;->e:I

    iput-object p1, p0, Lhl/b;->h:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lhl/b;->e:I

    iget-object p0, p0, Lhl/b;->h:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lhl/g;

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    return-object p0

    :goto_0
    iget-object p0, p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lhl/g;

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->w1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySpaceManager;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySpaceManager;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
