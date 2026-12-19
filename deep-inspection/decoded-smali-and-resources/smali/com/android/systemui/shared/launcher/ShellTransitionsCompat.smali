.class public Lcom/android/systemui/shared/launcher/ShellTransitionsCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "ShellTransitionsCompat"


# instance fields
.field private mShellTransitions:Lh5/c;


# direct methods
.method public constructor <init>(Lh5/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/shared/launcher/ShellTransitionsCompat;->mShellTransitions:Lh5/c;

    return-void
.end method


# virtual methods
.method public registerRemote(Lcom/android/systemui/shared/system/RemoteTransitionCompat;)V
    .locals 0

    return-void
.end method

.method public unregisterRemote(Lcom/android/systemui/shared/system/RemoteTransitionCompat;)V
    .locals 0

    return-void
.end method
