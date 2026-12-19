.class final Lcom/honeyspace/ui/common/pai/AutoInstallsLayout$autoInstallAppsMap$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/InstallSessionHelper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout$autoInstallAppsMap$2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout$autoInstallAppsMap$2;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout$autoInstallAppsMap$2;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout$autoInstallAppsMap$2;->INSTANCE:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout$autoInstallAppsMap$2;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout$autoInstallAppsMap$2;->invoke()Ljava/util/HashMap;

    move-result-object p0

    return-object p0
.end method

.method public final invoke()Ljava/util/HashMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method
