.class public Lcom/android/systemui/shared/launcher/SplitScreenCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "SplitScreenCompat"


# instance fields
.field private final mSplitScreen:Lcom/android/wm/shell/splitscreen/d;


# direct methods
.method public constructor <init>(Lcom/android/wm/shell/splitscreen/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/shared/launcher/SplitScreenCompat;->mSplitScreen:Lcom/android/wm/shell/splitscreen/d;

    return-void
.end method


# virtual methods
.method public startTasks(ILandroid/os/Bundle;ILandroid/os/Bundle;IFLcom/android/systemui/shared/system/RemoteTransitionCompat;)V
    .locals 0

    return-void
.end method
