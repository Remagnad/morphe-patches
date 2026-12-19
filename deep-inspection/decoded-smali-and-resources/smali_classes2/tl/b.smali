.class public final synthetic Ltl/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/desktopmode/SemDesktopModeManager$DesktopModeListener;


# instance fields
.field public final synthetic a:Lcom/sec/android/app/launcher/search/dex/SearchService;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/android/app/launcher/search/dex/SearchService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltl/b;->a:Lcom/sec/android/app/launcher/search/dex/SearchService;

    return-void
.end method


# virtual methods
.method public final onDesktopModeStateChanged(Lcom/samsung/android/desktopmode/SemDesktopModeState;)V
    .locals 0

    iget-object p0, p0, Ltl/b;->a:Lcom/sec/android/app/launcher/search/dex/SearchService;

    invoke-static {p0, p1}, Lcom/sec/android/app/launcher/search/dex/SearchService;->c(Lcom/sec/android/app/launcher/search/dex/SearchService;Lcom/samsung/android/desktopmode/SemDesktopModeState;)V

    return-void
.end method
