.class public final Lgl/e0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lcom/sec/android/app/launcher/Launcher;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/Launcher;)V
    .locals 0

    iput-object p1, p0, Lgl/e0;->e:Lcom/sec/android/app/launcher/Launcher;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget-object p0, p0, Lgl/e0;->e:Lcom/sec/android/app/launcher/Launcher;

    const-string v0, "clear LiveIconSupplier cache"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->clearIconMap()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
