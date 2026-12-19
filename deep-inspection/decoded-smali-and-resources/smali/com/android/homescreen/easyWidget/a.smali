.class public final Lcom/android/homescreen/easyWidget/a;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;)V
    .locals 0

    iput-object p1, p0, Lcom/android/homescreen/easyWidget/a;->e:Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    sget-object v0, Ldagger/hilt/android/EntryPointAccessors;->INSTANCE:Ldagger/hilt/android/EntryPointAccessors;

    iget-object p0, p0, Lcom/android/homescreen/easyWidget/a;->e:Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;

    iget-object p0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->a:Landroid/content/Context;

    if-eqz p0, :cond_1

    const-class v0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider$a;

    invoke-static {p0, v0}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider$a;

    check-cast p0, Lgl/t;

    invoke-virtual {p0}, Lgl/t;->l0()Lq7/i0;

    move-result-object p0

    const-string v0, "OneUI"

    invoke-virtual {p0, v0}, Lq7/i0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Required value was null."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
