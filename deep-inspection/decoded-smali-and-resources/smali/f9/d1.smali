.class public final Lf9/d1;
.super Ljava/util/TimerTask;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lf9/p1;

.field public final synthetic h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lf9/p1;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lf9/d1;->e:Lf9/p1;

    iput-object p2, p0, Lf9/d1;->h:Ljava/lang/String;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lf9/d1;->e:Lf9/p1;

    iget-object p0, p0, Lf9/d1;->h:Ljava/lang/String;

    invoke-static {v0, p0}, Lf9/p1;->access$addDynamicSearchable(Lf9/p1;Ljava/lang/String;)V

    invoke-static {v0, p0}, Lf9/p1;->access$invalidate(Lf9/p1;Ljava/lang/String;)V

    return-void
.end method
