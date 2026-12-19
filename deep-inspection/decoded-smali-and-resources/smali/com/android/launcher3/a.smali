.class public final Lcom/android/launcher3/a;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lcom/android/launcher3/LauncherFacadeProviderID;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/LauncherFacadeProviderID;)V
    .locals 0

    iput-object p1, p0, Lcom/android/launcher3/a;->e:Lcom/android/launcher3/LauncherFacadeProviderID;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    sget-object v0, Ldagger/hilt/android/EntryPointAccessors;->INSTANCE:Ldagger/hilt/android/EntryPointAccessors;

    iget-object p0, p0, Lcom/android/launcher3/a;->e:Lcom/android/launcher3/LauncherFacadeProviderID;

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context!!.applicationContext"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v0, Lcom/android/launcher3/LauncherFacadeProviderID$a;

    invoke-static {p0, v0}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/LauncherFacadeProviderID$a;

    check-cast p0, Lgl/t;

    iget-object p0, p0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq8/g;

    return-object p0
.end method
