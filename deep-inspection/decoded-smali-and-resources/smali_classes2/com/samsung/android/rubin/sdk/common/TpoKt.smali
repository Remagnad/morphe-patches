.class public final Lcom/samsung/android/rubin/sdk/common/TpoKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final allTpo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/android/rubin/sdk/common/TpoContext;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/samsung/app/honeyspace/edge/backup/f;

    const/16 v1, 0x21

    invoke-direct {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;-><init>(I)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Unknown;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Unknown;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$SleepTime;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$SleepTime;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$CommutingTime;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$CommutingTime;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$UpcomingEvent;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$UpcomingEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$CurrentPlace;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$CurrentPlace;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$AltPlace;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$AltPlace;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$DailyLiving;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$DailyLiving;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$CountryInfo;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$CountryInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$ExercisePlace;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$ExercisePlace;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Driving;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Driving;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Transporting;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Transporting;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Commuting;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Commuting;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Wakeup;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Wakeup;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Trip;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Trip;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Refreshing;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Refreshing;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$MusicListening;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$MusicListening;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Working;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Working;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Studying;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Studying;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$OnlineShopping;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$OnlineShopping;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Presence;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Presence;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Exercising;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Exercising;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Eating;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Eating;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Cooking;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Cooking;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$WatchingSport;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$WatchingSport;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Gardening;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Gardening;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$CaringPets;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$CaringPets;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$CaringChildren;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$CaringChildren;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$PlayingGames;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$PlayingGames;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Relaxing;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Relaxing;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Nightlife;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Nightlife;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Walking;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Walking;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$Smombie;->values()[Lcom/samsung/android/rubin/sdk/common/Tpo$Smombie;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/backup/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Lcom/samsung/android/rubin/sdk/common/TpoContext;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/TpoKt;->allTpo:Ljava/util/List;

    return-void
.end method

.method public static final getAllTpo()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/rubin/sdk/common/TpoContext;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/samsung/android/rubin/sdk/common/TpoKt;->allTpo:Ljava/util/List;

    return-object v0
.end method
