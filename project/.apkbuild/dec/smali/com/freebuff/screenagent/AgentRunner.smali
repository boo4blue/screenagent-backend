.class public Lcom/freebuff/screenagent/AgentRunner;
.super Ljava/lang/Object;
.source "AgentRunner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;,
        Lcom/freebuff/screenagent/AgentRunner$Target;
    }
.end annotation


# static fields
.field private static final CLIENT_HARD_LIMIT:I = 0x7fffffff

.field private static final TAG:Ljava/lang/String; = "ScreenAgentRunner"


# instance fields
.field private volatile active:Z

.field private final api:Lcom/freebuff/screenagent/AgentApiClient;

.field private final cancelWorker:Ljava/util/concurrent/ExecutorService;

.field private final conversation:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final conversationLock:Ljava/lang/Object;

.field private final finalizing:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private volatile maxSteps:I

.field private final service:Lcom/freebuff/screenagent/OverlayService;

.field private volatile stopReason:Ljava/lang/String;

.field private volatile stopSource:Ljava/lang/String;

.field private volatile stopRequested:Z

.field private volatile taskId:Ljava/lang/String;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Lcom/freebuff/screenagent/AgentApiClient;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentApiClient;-><init>()V

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->api:Lcom/freebuff/screenagent/AgentApiClient;

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->conversationLock:Ljava/lang/Object;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->conversation:Ljava/util/List;

    .line 35
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->finalizing:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 37
    new-instance v0, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->worker:Ljava/util/concurrent/ExecutorService;

    .line 42
    new-instance v0, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->cancelWorker:Ljava/util/concurrent/ExecutorService;

    .line 48
    iput-boolean v1, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    .line 49
    iput-boolean v1, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    .line 51
    const/16 v0, 0xf

    iput v0, p0, Lcom/freebuff/screenagent/AgentRunner;->maxSteps:I

    .line 54
    iput-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    .line 55
    return-void
.end method

.method private static atLabel(Lcom/freebuff/screenagent/AgentRunner$Target;)Ljava/lang/String;
    .locals 2

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/freebuff/screenagent/AgentRunner$Target;->x:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/freebuff/screenagent/AgentRunner$Target;->y:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 438
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner$Target;->label:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner$Target;->label:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/freebuff/screenagent/AgentRunner$Target;->label:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private buildStepRequest(Ljava/lang/String;Ljava/util/List;Lorg/json/JSONObject;Ljava/util/List;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->settingsSnapshot()Lcom/freebuff/screenagent/Settings$Snapshot;

    move-result-object v0

    .line 147
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 148
    iget-object v2, p0, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    if-eqz v2, :cond_0

    const-string v2, "taskId"

    iget-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 149
    :cond_0
    const-string v2, "platform"

    const-string v3, "android"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 150
    const/16 v2, 0x7d0

    invoke-static {p1, v2}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const-string v2, "goal"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 151
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1, p2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string p2, "messages"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 153
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 154
    iget-object p2, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {p2}, Lcom/freebuff/screenagent/OverlayService;->getSelectionsSnapshot()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/freebuff/screenagent/Selection;

    .line 155
    invoke-virtual {v2}, Lcom/freebuff/screenagent/Selection;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 156
    goto :goto_0

    .line 157
    :cond_1
    const-string p2, "selections"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 158
    const-string p1, "observation"

    invoke-virtual {v1, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 159
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1, p4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string p2, "actionLog"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 161
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 162
    iget-object p2, v0, Lcom/freebuff/screenagent/Settings$Snapshot;->allowedApps:Ljava/util/List;

    invoke-static {p2}, Lcom/freebuff/screenagent/Actions;->toArray(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object p2

    const-string p3, "allowedApps"

    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 163
    const-string p2, "scope"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 164
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v1, v0}, Lcom/freebuff/screenagent/Extras;->decorate(Lorg/json/JSONObject;Landroid/content/Context;)V

    return-object v1
.end method

.method private collectServerReasons(Lorg/json/JSONObject;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 361
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 362
    if-nez p1, :cond_0

    return-object v0

    .line 363
    :cond_0
    const-string v1, "reasons"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 364
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 365
    move v3, v2

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 366
    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 367
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 365
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 370
    :cond_2
    const-string v1, "required"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 371
    const-string p1, "The server marked this action as needing confirmation."

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 373
    :cond_3
    return-object v0
.end method

.method private conversationSnapshot()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->conversationLock:Ljava/lang/Object;

    monitor-enter v0

    .line 140
    :try_start_0
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->conversation:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x8

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 141
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->conversation:Ljava/util/List;

    iget-object v4, p0, Lcom/freebuff/screenagent/AgentRunner;->conversation:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v3, v1, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v2

    .line 142
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private executeAction(Lorg/json/JSONObject;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;
    .locals 19

    .line 442
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "Attempted "

    const-string v0, "down"

    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object v4

    .line 443
    const-string v5, "Action"

    if-nez v4, :cond_0

    const-string v0, "The accessibility service is not connected. Turn on Screen Agent in Android accessibility settings, then try again."

    invoke-static {v0, v5}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 444
    :cond_0
    const-string v6, "action"

    const-string v7, ""

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 446
    :try_start_0
    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "tap"

    const-string v9, "doubleTap"

    sparse-switch v6, :sswitch_data_0

    :cond_1
    goto/16 :goto_0

    :sswitch_0
    :try_start_1
    const-string v6, "longPress"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x4

    goto/16 :goto_1

    :sswitch_1
    const-string v6, "swipe"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/16 v6, 0x8

    goto :goto_1

    :sswitch_2
    const-string v6, "pinch"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/16 v6, 0xa

    goto :goto_1

    :sswitch_3
    const-string v6, "wait"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :sswitch_4
    const-string v6, "drag"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x7

    goto :goto_1

    :sswitch_5
    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x2

    goto :goto_1

    :sswitch_6
    const-string v6, "see"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x0

    goto :goto_1

    :sswitch_7
    const-string v6, "typeText"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x5

    goto :goto_1

    :sswitch_8
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x3

    goto :goto_1

    :sswitch_9
    const-string v6, "scroll"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/16 v6, 0x9

    goto :goto_1

    :sswitch_a
    const-string v6, "pressKey"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v6, :cond_1

    const/4 v6, 0x6

    goto :goto_1

    :goto_0
    const/4 v6, -0x1

    :goto_1
    const-string v10, "direction"

    const-string v12, ", "

    move-object/from16 v16, v9

    const-string v9, " "

    const-string v13, "y"

    const-string v14, "x"

    const-string v15, "up"

    move-object/from16 v17, v8

    move-object/from16 v18, v9

    const-string v8, "ms"

    packed-switch v6, :pswitch_data_0

    .line 559
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    goto/16 :goto_9

    .line 548
    :pswitch_0
    const-string v0, "center"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 549
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    double-to-float v5, v5

    .line 550
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v0, v6

    .line 551
    const-string v6, "scale"

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v2, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 552
    invoke-virtual {v4, v5, v0, v6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->pinch(FFF)Z

    move-result v4

    .line 553
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Pinched at "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " with scale "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 554
    if-eqz v4, :cond_2

    const-string v4, "Pinch completed."

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 555
    :cond_2
    const-string v4, "The pinch gesture was cancelled or blocked by the system. The app may not support this gesture here."

    invoke-static {v4, v0}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 529
    :pswitch_1
    invoke-virtual {v2, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 530
    const-string v5, "amount"

    const-wide/high16 v6, 0x4079000000000000L    # 400.0

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v13, v5

    .line 533
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v6, "right"

    sparse-switch v5, :sswitch_data_1

    :cond_3
    goto :goto_2

    :sswitch_b
    :try_start_3
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v10, 0x2

    goto :goto_3

    :sswitch_c
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v10, 0x0

    goto :goto_3

    :sswitch_d
    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v10, 0x1

    goto :goto_3

    :goto_2
    const/4 v10, -0x1

    :goto_3
    packed-switch v10, :pswitch_data_1

    .line 537
    goto :goto_4

    .line 536
    :pswitch_2
    const-string v0, "left"

    goto :goto_5

    .line 535
    :pswitch_3
    goto :goto_5

    .line 534
    :pswitch_4
    move-object v0, v15

    goto :goto_5

    .line 537
    :goto_4
    move-object v0, v6

    .line 539
    :goto_5
    iget-object v5, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v5}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v5

    .line 540
    const/4 v6, 0x0

    aget v7, v5, v6

    const/4 v8, 0x1

    aget v5, v5, v8

    invoke-direct {v1, v0, v13, v7, v5}, Lcom/freebuff/screenagent/AgentRunner;->swipePoints(Ljava/lang/String;FII)[F

    move-result-object v0

    .line 541
    aget v5, v0, v6

    aget v6, v0, v8

    const/4 v7, 0x2

    aget v7, v0, v7

    const/4 v8, 0x3

    aget v8, v0, v8

    const-wide/16 v9, 0x168

    move-object/from16 v0, v18

    invoke-virtual/range {v4 .. v10}, Lcom/freebuff/screenagent/AgentAccessibilityService;->stroke(FFFFJ)Z

    move-result v4

    .line 542
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Scrolled "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " px"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 543
    if-eqz v4, :cond_4

    const-string v4, "Scroll completed."

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 544
    :cond_4
    const-string v4, "The scroll gesture was cancelled or blocked by the system. The screen may not be scrollable here or an app change interrupted it."

    invoke-static {v4, v0}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 517
    :pswitch_5
    move-object/from16 v0, v18

    invoke-virtual {v2, v10, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 518
    const-string v5, "distance"

    const-wide v6, 0x4072c00000000000L    # 300.0

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v13, v5

    .line 519
    const-wide/16 v5, 0x12c

    invoke-virtual {v2, v8, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    const-wide/16 v7, 0x1388

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    const-wide/16 v7, 0x64

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 520
    iget-object v5, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v5}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v5

    .line 521
    const/4 v6, 0x0

    aget v7, v5, v6

    const/4 v8, 0x1

    aget v5, v5, v8

    invoke-direct {v1, v12, v13, v7, v5}, Lcom/freebuff/screenagent/AgentRunner;->swipePoints(Ljava/lang/String;FII)[F

    move-result-object v5

    .line 522
    aget v6, v5, v6

    aget v7, v5, v8

    const/4 v8, 0x2

    aget v8, v5, v8

    const/4 v14, 0x3

    aget v14, v5, v14

    move v5, v6

    move v6, v7

    move v7, v8

    move v8, v14

    invoke-virtual/range {v4 .. v10}, Lcom/freebuff/screenagent/AgentAccessibilityService;->stroke(FFFFJ)Z

    move-result v4

    .line 523
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Swiped "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " px"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 524
    if-eqz v4, :cond_5

    const-string v4, "Swipe completed."

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 525
    :cond_5
    const-string v4, "The swipe gesture was cancelled or blocked by the system. The app may have interrupted it or the gesture was blocked."

    invoke-static {v4, v0}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 502
    :pswitch_6
    const-string v0, "from"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 503
    const-string v5, "to"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 504
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v15, v6

    .line 505
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v0, v6

    .line 506
    invoke-virtual {v5, v14}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v14, v6

    .line 507
    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    double-to-float v13, v5

    .line 508
    const-wide/16 v5, 0x1f4

    invoke-virtual {v2, v8, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    const-wide/16 v7, 0x2710

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    const-wide/16 v7, 0x64

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 509
    move v5, v15

    move v6, v0

    move v7, v14

    move v8, v13

    invoke-virtual/range {v4 .. v10}, Lcom/freebuff/screenagent/AgentAccessibilityService;->stroke(FFFFJ)Z

    move-result v4

    .line 510
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Dragged from "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " to "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 511
    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 512
    if-eqz v4, :cond_6

    const-string v4, "Drag completed."

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 513
    :cond_6
    const-string v4, "The drag gesture was cancelled or blocked by the system. The app may not support dragging this item or the gesture was interrupted."

    invoke-static {v4, v0}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 495
    :pswitch_7
    const-string v0, "key"

    invoke-virtual {v2, v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 496
    invoke-virtual {v4, v0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->pressKey(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object v4

    .line 497
    iget-boolean v5, v4, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->ok:Z

    if-nez v5, :cond_7

    iget-object v4, v4, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->error:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Pressed "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 498
    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Pressed "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v4, v4, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->detail:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 484
    :pswitch_8
    move-object/from16 v0, v18

    const-string v5, "text"

    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 485
    const-string v6, "submit"

    const/4 v8, 0x0

    invoke-virtual {v2, v6, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 486
    invoke-virtual {v4, v5, v6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->typeText(Ljava/lang/String;Z)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object v4

    .line 487
    iget-boolean v8, v4, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->ok:Z

    if-nez v8, :cond_8

    iget-object v0, v4, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->error:Ljava/lang/String;

    const-string v4, "Attempted to type text"

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 488
    :cond_8
    const-string v8, "\n"

    invoke-virtual {v5, v8, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 489
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v8, 0x30

    if-le v5, v8, :cond_9

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v8, 0x30

    const/4 v9, 0x0

    invoke-virtual {v0, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\u2026"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 490
    :cond_9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Typed \""

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\""

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v6, :cond_a

    const-string v7, " and pressed Enter"

    :cond_a
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 491
    iget-object v4, v4, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->detail:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 464
    :pswitch_9
    invoke-direct {v1, v2, v4}, Lcom/freebuff/screenagent/AgentRunner;->resolveTarget(Lorg/json/JSONObject;Lcom/freebuff/screenagent/AgentAccessibilityService;)Lcom/freebuff/screenagent/AgentRunner$Target;

    move-result-object v0

    .line 465
    iget-boolean v5, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->ok:Z

    if-nez v5, :cond_b

    iget-object v0, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->error:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {p1 .. p1}, Lcom/freebuff/screenagent/Actions;->shortLabel(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 468
    :cond_b
    move-object/from16 v5, v17

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 469
    invoke-direct {v1, v2, v4, v0}, Lcom/freebuff/screenagent/AgentRunner;->tapAction(Lorg/json/JSONObject;Lcom/freebuff/screenagent/AgentAccessibilityService;Lcom/freebuff/screenagent/AgentRunner$Target;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 471
    :cond_c
    move-object/from16 v5, v16

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 472
    iget v5, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->x:F

    iget v6, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->y:F

    invoke-virtual {v4, v5, v6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->doubleTap(FF)Z

    move-result v4

    .line 473
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Double-tapped "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v0}, Lcom/freebuff/screenagent/AgentRunner;->atLabel(Lcom/freebuff/screenagent/AgentRunner$Target;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 475
    :cond_d
    const-wide/16 v5, 0x320

    invoke-virtual {v2, v8, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    const-wide/16 v7, 0x2710

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    const-wide/16 v7, 0x64

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 476
    iget v7, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->x:F

    iget v8, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->y:F

    invoke-virtual {v4, v7, v8, v5, v6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->longPress(FFJ)Z

    move-result v4

    .line 477
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Long-pressed "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v0}, Lcom/freebuff/screenagent/AgentRunner;->atLabel(Lcom/freebuff/screenagent/AgentRunner$Target;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " for "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " ms"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 479
    :goto_6
    if-eqz v4, :cond_e

    const-string v4, "Gesture completed."

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 480
    :cond_e
    const-string v4, "The gesture was cancelled or blocked by the system. The app may have interrupted it or the target stopped responding."

    invoke-static {v4, v0}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 451
    :pswitch_a
    const-wide/16 v4, 0x0

    invoke-virtual {v2, v8, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    const-wide/16 v8, 0x2710

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 452
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    add-long/2addr v8, v6

    .line 453
    :goto_7
    iget-boolean v0, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-nez v0, :cond_10

    .line 454
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    sub-long v12, v8, v12

    .line 455
    cmp-long v0, v12, v4

    if-gtz v0, :cond_f

    goto :goto_8

    .line 456
    :cond_f
    const-wide/16 v14, 0x50

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    invoke-static {v12, v13}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    .line 457
    goto :goto_7

    .line 458
    :cond_10
    :goto_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Waited "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ms"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "Wait finished."

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 448
    :pswitch_b
    const-string v0, "Looked at the screen"

    const-string v4, "Fresh screenshot and accessibility observation captured."

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    .line 559
    :goto_9
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown action \""

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\"."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    return-object v0

    .line 561
    :catchall_0
    move-exception v0

    .line 562
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Action failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ScreenAgentRunner"

    invoke-static {v5, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 563
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The action could not be executed ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :exc_has_message

    const-string v5, "no error message"

    :exc_has_message
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {p1 .. p1}, Lcom/freebuff/screenagent/Actions;->shortLabel(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4c1288e4 -> :sswitch_a
        -0x361a1933 -> :sswitch_9
        -0x300d11ee -> :sswitch_8
        -0x284fe479 -> :sswitch_7
        0x1bc53 -> :sswitch_6
        0x1bfa3 -> :sswitch_5
        0x2f2d34 -> :sswitch_4
        0x379175 -> :sswitch_3
        0x65bacba -> :sswitch_2
        0x68c3f3a -> :sswitch_1
        0x6ce9b27 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        0xe9b -> :sswitch_d
        0x2f24a2 -> :sswitch_c
        0x677c21c -> :sswitch_b
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method private tapAction(Lorg/json/JSONObject;Lcom/freebuff/screenagent/AgentAccessibilityService;Lcom/freebuff/screenagent/AgentRunner$Target;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;
    .locals 10

    const-string v0, "count"
    const/4 v1, 0x1
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v0

    const-string v2, "intervalMs"
    const/16 v3, 0xc8
    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v2

    iget v3, p3, Lcom/freebuff/screenagent/AgentRunner$Target;->x:F
    iget v4, p3, Lcom/freebuff/screenagent/AgentRunner$Target;->y:F

    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Tapped "
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p3}, Lcom/freebuff/screenagent/AgentRunner;->atLabel(Lcom/freebuff/screenagent/AgentRunner$Target;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-gt v0, v1, :multi

    const/4 v6, 0x0
    :attempt
    iget-boolean v7, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z
    if-nez v7, :stopped
    invoke-virtual {p2, v3, v4}, Lcom/freebuff/screenagent/AgentAccessibilityService;->tap(FF)Z
    move-result v7
    if-nez v7, :done
    add-int/lit8 v6, v6, 0x1
    const/4 v7, 0x3
    if-ge v6, v7, :failed_single
    const-wide/16 v7, 0x96
    invoke-static {v7, v8}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V
    goto :attempt

    :failed_single
    const-string v0, "Tap was cancelled or blocked by the system after 3 attempts."
    goto :failed

    :multi
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1

    move-object v3, p2
    move-object v4, p0
    iget v5, p3, Lcom/freebuff/screenagent/AgentRunner$Target;->x:F
    iget v6, p3, Lcom/freebuff/screenagent/AgentRunner$Target;->y:F
    move v7, v0
    move v8, v2
    invoke-static/range {v3 .. v8}, Lcom/freebuff/screenagent/Extras;->multiTap(Landroid/accessibilityservice/AccessibilityService;Lcom/freebuff/screenagent/AgentRunner;FFII)Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :stopped

    const-string v4, "!"
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :multi_ok
    move-object v0, v3
    goto :failed

    :multi_ok
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, " "
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, " times (every "
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, " ms; "
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, ")"
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :done
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Gesture completed."
    invoke-static {v0, v1}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;
    move-result-object v0
    return-object v0

    :failed
    const-string v1, "Tap failed."
    invoke-static {v0, v1}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;
    move-result-object v0
    return-object v0

    :stopped
    const-string v0, "Stopped during the tap loop."
    const-string v1, "Stopped by user."
    invoke-static {v0, v1}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;
    move-result-object v0
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V
    return-object v0
.end method

.method public isStopRequested()Z
    .locals 1
    iget-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z
    return v0
.end method

.method private finishDone(ILjava/lang/String;)V
    .locals 10

    .line 617
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->finalizing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 618
    :cond_0
    iput-object v2, p0, Lcom/freebuff/screenagent/AgentRunner;->stopReason:Ljava/lang/String;
    if-nez p2, :cond_1

    const-string p2, "Finished."

    :cond_1
    const/16 v0, 0x1f40

    invoke-static {p2, v0}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    .line 619
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->ensureOverlaysVisibleSync()V

    .line 620
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->conversationLock:Ljava/lang/Object;

    monitor-enter v0

    .line 621
    :try_start_0
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->conversation:Ljava/util/List;

    const-string v3, "assistant"

    invoke-static {v3, p2}, Lcom/freebuff/screenagent/AgentRunner;->message(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 622
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 623
    iget-object v4, p0, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    .line 624
    if-eqz v4, :cond_2

    iget-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v6, "done"

    const-string v8, "ok"

    const-string v9, "Task completed."

    move v5, p1

    move-object v7, p2

    invoke-static/range {v3 .. v9}, Lcom/freebuff/screenagent/LocalLog;->add(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 625
    :cond_2
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v0, ""

    invoke-virtual {p1, v2, v0}, Lcom/freebuff/screenagent/OverlayService;->uiSetTyping(ZLjava/lang/String;)V

    .line 626
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {p1, p2}, Lcom/freebuff/screenagent/OverlayService;->uiAddAssistant(Ljava/lang/String;)V

    .line 627
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Done: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v2}, Lcom/freebuff/screenagent/OverlayService;->uiAddLog(Ljava/lang/String;Z)V

    .line 628
    iput-boolean v2, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    .line 629
    iput-boolean v2, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    .line 630
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/OverlayService;->onTaskEndedUI()V

    .line 631
    return-void

    .line 622
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private finishError(Ljava/lang/String;)V
    .locals 10

    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0, p1}, Lcom/freebuff/screenagent/Extras;->reportError(Landroid/content/Context;Ljava/lang/String;)V

    .line 634
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->finalizing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 635
    :cond_0
    iput-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->stopReason:Ljava/lang/String;
    if-nez p1, :cond_1

    const-string p1, "The task stopped."

    :cond_1
    const/16 v0, 0x258

    invoke-static {p1, v0}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 636
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->ensureOverlaysVisibleSync()V

    .line 637
    iget-object v4, p0, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    .line 638
    iget-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v8, "error"

    move-object v9, p1

    const/4 v5, 0x0

    const-string v6, "error"

    const-string v7, "Task stopped with an error."

    invoke-static/range {v3 .. v9}, Lcom/freebuff/screenagent/LocalLog;->add(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    :cond_2
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v3, ""

    invoke-virtual {v0, v1, v3}, Lcom/freebuff/screenagent/OverlayService;->uiSetTyping(ZLjava/lang/String;)V

    .line 640
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0, p1}, Lcom/freebuff/screenagent/OverlayService;->uiAddErrorMessage(Ljava/lang/String;)V

    .line 641
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Stopped: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v2}, Lcom/freebuff/screenagent/OverlayService;->uiAddLog(Ljava/lang/String;Z)V

    .line 642
    iput-boolean v1, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    .line 643
    iput-boolean v1, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    .line 644
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/OverlayService;->onTaskEndedUI()V

    .line 645
    return-void
.end method

.method private finishStopped()V
    .locals 10

    .line 647
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->stopReason:Ljava/lang/String;

    if-eqz v0, :fs_has_reason

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/AgentRunner;->finishError(Ljava/lang/String;)V

    return-void

    :fs_has_reason
    .line 648
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->finalizing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 649
    :cond_0
    iput-object v2, p0, Lcom/freebuff/screenagent/AgentRunner;->stopReason:Ljava/lang/String;
    iget-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    .line 650
    iput-boolean v2, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    .line 651
    iput-boolean v2, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    .line 652
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v1}, Lcom/freebuff/screenagent/OverlayService;->ensureOverlaysVisibleSync()V

    .line 654
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    .line 655
    if-eqz v1, :cond_1

    .line 656
    iget-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v8, "stopped"

    const-string v9, ""

    const/4 v5, 0x0

    const-string v6, "stop"

    iget-object v6, p0, Lcom/freebuff/screenagent/AgentRunner;->stopSource:Ljava/lang/String;

    if-nez v6, :fs_src_ok

    const-string v6, "unknown (no Stop button set the stop flag)"

    :fs_src_ok

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Stopped. Source: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v6, "stop"

    move-object v4, v1

    invoke-static/range {v3 .. v9}, Lcom/freebuff/screenagent/LocalLog;->add(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 657
    iget-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v3}, Lcom/freebuff/screenagent/OverlayService;->settingsSnapshot()Lcom/freebuff/screenagent/Settings$Snapshot;

    move-result-object v3

    .line 659
    :try_start_0
    iget-object v4, p0, Lcom/freebuff/screenagent/AgentRunner;->cancelWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda2;

    invoke-direct {v5, v3, v1}, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda2;-><init>(Lcom/freebuff/screenagent/Settings$Snapshot;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 669
    goto :goto_0

    .line 667
    :catchall_0
    move-exception v1

    .line 671
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lcom/freebuff/screenagent/OverlayService;->uiSetTyping(ZLjava/lang/String;)V

    .line 672
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    if-eqz v0, :cond_2

    const-string v0, "Stopped."

    goto :goto_1

    :cond_2
    const-string v0, "Task ended."

    :goto_1
    invoke-virtual {v1, v0}, Lcom/freebuff/screenagent/OverlayService;->uiAddSystemMessage(Ljava/lang/String;)V

    .line 673
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v1, "Stopped by user."

    invoke-virtual {v0, v1, v2}, Lcom/freebuff/screenagent/OverlayService;->uiAddLog(Ljava/lang/String;Z)V

    .line 674
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->onTaskEndedUI()V

    .line 675
    return-void
.end method

.method static synthetic lambda$finishStopped$3(Lcom/freebuff/screenagent/Settings$Snapshot;Ljava/lang/String;)V
    .locals 2

    .line 662
    :try_start_0
    new-instance v0, Lcom/freebuff/screenagent/AgentApiClient;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentApiClient;-><init>()V

    iget-object v1, p0, Lcom/freebuff/screenagent/Settings$Snapshot;->serverUrl:Ljava/lang/String;

    iget-object p0, p0, Lcom/freebuff/screenagent/Settings$Snapshot;->apiToken:Ljava/lang/String;

    invoke-virtual {v0, v1, p0, p1}, Lcom/freebuff/screenagent/AgentApiClient;->cancel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 665
    goto :goto_0

    .line 663
    :catchall_0
    move-exception p0

    .line 666
    :goto_0
    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 38
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "screen-agent-loop"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 39
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 40
    return-object v0
.end method

.method static synthetic lambda$new$1(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 43
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "screen-agent-cancel"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 44
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 45
    return-object v0
.end method

.method private static logEntry(ILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 168
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 170
    :try_start_0
    const-string v1, "step"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 171
    const-string p0, "action"

    const/16 v1, 0x28

    invoke-static {p1, v1}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 172
    const-string p0, "summary"

    const/16 p1, 0x17c

    invoke-static {p2, p1}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 173
    const-string p0, "ok"

    invoke-virtual {v0, p0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 174
    const-string p0, "result"

    if-nez p4, :cond_0

    const-string p4, ""

    :cond_0
    const/16 p1, 0x226

    invoke-static {p4, p1}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    goto :goto_0

    .line 175
    :catch_0
    move-exception p0

    .line 178
    :goto_0
    return-object v0
.end method

.method private static message(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 128
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 130
    :try_start_0
    const-string v1, "role"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 131
    const-string p0, "content"

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    goto :goto_0

    .line 132
    :catch_0
    move-exception p0

    .line 135
    :goto_0
    return-object v0
.end method

.method private resolveTarget(Lorg/json/JSONObject;Lcom/freebuff/screenagent/AgentAccessibilityService;)Lcom/freebuff/screenagent/AgentRunner$Target;
    .locals 9

    .line 411
    new-instance v0, Lcom/freebuff/screenagent/AgentRunner$Target;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/freebuff/screenagent/AgentRunner$Target;-><init>(Lcom/freebuff/screenagent/AgentRunner$1;)V

    .line 412
    const-string v1, "target"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "the password field"

    const/16 v4, 0x30

    const/4 v5, 0x1

    const-string v6, "\""

    if-eqz v2, :cond_4

    .line 413
    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v2, p1

    .line 414
    invoke-virtual {p2, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->findTarget(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1

    .line 415
    if-eqz p1, :cond_2

    iget-boolean p2, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->ok:Z

    if-nez p2, :cond_0

    goto :goto_1

    .line 420
    :cond_0
    iput-boolean v5, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->ok:Z

    .line 421
    iget-object p2, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->exactCenterX()F

    move-result p2

    iput p2, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->x:F

    .line 422
    iget-object p2, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->exactCenterY()F

    move-result p2

    iput p2, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->y:F

    .line 423
    iget-boolean p2, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->sensitive:Z

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->label:Ljava/lang/String;

    invoke-static {p1, v4}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    iput-object v3, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->label:Ljava/lang/String;

    .line 424
    return-object v0

    .line 416
    :cond_2
    :goto_1
    const/4 p2, 0x0

    iput-boolean p2, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->ok:Z

    .line 417
    if-nez p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not find target \""

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "\" on the screen. Check the text or use see to look again."

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    iget-object p1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->error:Ljava/lang/String;

    :goto_2
    iput-object p1, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->error:Ljava/lang/String;

    .line 418
    return-object v0

    .line 426
    :cond_4
    iput-boolean v5, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->ok:Z

    .line 427
    const-string v1, "x"

    const-wide/16 v7, 0x0

    invoke-virtual {p1, v1, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->x:F

    .line 428
    const-string v1, "y"

    invoke-virtual {p1, v1, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    double-to-float p1, v1

    iput p1, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->y:F

    .line 429
    iget p1, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->x:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v1, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->y:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {p2, p1, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->nodeAt(II)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    move-result-object p1

    .line 430
    if-eqz p1, :cond_6

    iget-object p2, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    if-eqz p2, :cond_6

    iget-object p2, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6

    .line 431
    iget-boolean p2, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->sensitive:Z

    if-eqz p2, :cond_5

    goto :goto_3

    :cond_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    invoke-static {p1, v4}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_3
    iput-object v3, v0, Lcom/freebuff/screenagent/AgentRunner$Target;->label:Ljava/lang/String;

    .line 433
    :cond_6
    return-object v0
.end method

.method private runTask(Ljava/lang/String;Ljava/util/List;)V
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 187
    move-object/from16 v1, p0

    const-string v0, "target"

    const-string v2, "action"

    const-string v3, ""

    :try_start_0
    iget-object v4, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v5, "Initial screen before the task."

    const/4 v6, 0x1

    invoke-virtual {v4, v6, v5}, Lcom/freebuff/screenagent/OverlayService;->captureObservation(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 188
    iget-boolean v5, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-eqz v5, :cond_0

    .line 189
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    .line 190
    return-void

    .line 192
    :cond_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 193
    const/4 v8, 0x0

    .line 195
    :goto_0
    iget-boolean v9, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-nez v9, :cond_28

    .line 196
    add-int/2addr v8, v6

    .line 197
    const v9, 0x7fffffff

    if-le v8, v9, :cond_1

    .line 198
    const-string v0, "Stopped: the client safety limit was reached."

    invoke-direct {v1, v0}, Lcom/freebuff/screenagent/AgentRunner;->finishError(Ljava/lang/String;)V

    .line 199
    return-void

    .line 201
    :cond_1
    invoke-direct {v1}, Lcom/freebuff/screenagent/AgentRunner;->scopeOk()Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v10, "Stopped: the current app is not in the allowed app list, or the Screen Agent accessibility service is off. Switch back to an allowed app and make sure Screen Agent is turned on in Android accessibility settings."

    if-nez v9, :cond_2

    .line 202
    :try_start_1
    invoke-direct {v1, v10}, Lcom/freebuff/screenagent/AgentRunner;->finishError(Ljava/lang/String;)V

    .line 203
    return-void

    .line 206
    :cond_2

    iget-boolean v9, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-eqz v9, :sc1_go

    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    return-void

    :sc1_go
    iget-object v9, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    if-ne v8, v6, :cond_3

    const-string v11, "Looking at the screen"

    goto :goto_1

    :cond_3
    const-string v11, "Deciding the next step"

    :goto_1
    invoke-virtual {v9, v6, v11}, Lcom/freebuff/screenagent/OverlayService;->uiSetTyping(ZLjava/lang/String;)V

    .line 207
    iget-object v9, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v9}, Lcom/freebuff/screenagent/OverlayService;->settingsSnapshot()Lcom/freebuff/screenagent/Settings$Snapshot;

    move-result-object v9

    .line 208
    move-object/from16 v11, p1

    move-object/from16 v12, p2

    invoke-direct {v1, v11, v12, v4, v5}, Lcom/freebuff/screenagent/AgentRunner;->buildStepRequest(Ljava/lang/String;Ljava/util/List;Lorg/json/JSONObject;Ljava/util/List;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 212
    :try_start_2
    iget-object v13, v1, Lcom/freebuff/screenagent/AgentRunner;->api:Lcom/freebuff/screenagent/AgentApiClient;

    iget-object v14, v9, Lcom/freebuff/screenagent/Settings$Snapshot;->serverUrl:Ljava/lang/String;

    iget-object v9, v9, Lcom/freebuff/screenagent/Settings$Snapshot;->apiToken:Ljava/lang/String;

    invoke-direct {v1, v14, v9, v4}, Lcom/freebuff/screenagent/AgentRunner;->stepWithRetry(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_2
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 217
    nop

    .line 218
    :try_start_3
    iget-boolean v9, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-eqz v9, :cond_4

    .line 219
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    .line 220
    return-void

    .line 223
    :cond_4
    iget-object v9, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v9, v4}, Lcom/freebuff/screenagent/Extras;->notice(Lcom/freebuff/screenagent/OverlayService;Lorg/json/JSONObject;)V

    const-string v9, "taskId"

    invoke-virtual {v4, v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 224
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_5

    iput-object v9, v1, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    .line 225
    :cond_5
    const-string v9, "maxSteps"

    const/16 v13, 0xf

    invoke-virtual {v4, v9, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 226
    iput v9, v1, Lcom/freebuff/screenagent/AgentRunner;->maxSteps:I

    .line 227
    :cond_6
    const-string v9, "step"

    invoke-virtual {v4, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 230
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    invoke-static {v13}, Lcom/freebuff/screenagent/Actions;->validate(Lorg/json/JSONObject;)Lcom/freebuff/screenagent/Actions$Result;

    move-result-object v13

    .line 231
    iget-boolean v14, v13, Lcom/freebuff/screenagent/Actions$Result;->ok:Z

    if-nez v14, :cond_7

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The server sent an invalid action ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v13, Lcom/freebuff/screenagent/Actions$Result;->error:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "). The task was stopped."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/freebuff/screenagent/AgentRunner;->finishError(Ljava/lang/String;)V

    .line 233
    return-void

    .line 235
    :cond_7
    iget-object v13, v13, Lcom/freebuff/screenagent/Actions$Result;->action:Lorg/json/JSONObject;

    .line 236
    invoke-virtual {v13, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 238
    iget-object v14, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    iget v7, v1, Lcom/freebuff/screenagent/AgentRunner;->maxSteps:I

    invoke-virtual {v14, v6, v9, v7}, Lcom/freebuff/screenagent/OverlayService;->uiSetBusy(ZII)V

    .line 239
    iget-object v7, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    iget v14, v1, Lcom/freebuff/screenagent/AgentRunner;->maxSteps:I

    invoke-static {v13}, Lcom/freebuff/screenagent/Actions;->describe(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v9, v14, v6}, Lcom/freebuff/screenagent/OverlayService;->uiUpdateHud(IILjava/lang/String;)V

    .line 241
    const-string v6, "done"

    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 242
    const-string v0, "summary"

    const-string v2, "Finished."

    invoke-virtual {v13, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v9, v0}, Lcom/freebuff/screenagent/AgentRunner;->finishDone(ILjava/lang/String;)V

    .line 243
    return-void

    .line 247
    :cond_8
    const-string v6, "risk"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 248
    if-eqz v4, :cond_9

    const-string v6, "required"

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_9

    const/4 v6, 0x1

    goto :goto_2

    :cond_9
    const/4 v6, 0x0

    .line 249
    :goto_2
    invoke-direct {v1, v4}, Lcom/freebuff/screenagent/AgentRunner;->collectServerReasons(Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object v4

    .line 251
    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object v7

    .line 252
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 253
    if-eqz v7, :cond_d

    invoke-static {v13}, Lcom/freebuff/screenagent/Actions;->isClickLike(Lorg/json/JSONObject;)Z

    move-result v16

    if-eqz v16, :cond_d

    .line 254
    invoke-static {v13}, Lcom/freebuff/screenagent/Actions;->pointOf(Lorg/json/JSONObject;)[I

    move-result-object v16

    .line 255
    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v17

    move-object/from16 v20, v2

    if-eqz v17, :cond_c

    .line 256
    invoke-virtual {v13, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->findTarget(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object v2

    .line 257
    if-eqz v2, :cond_a

    move-object/from16 v21, v0

    iget-boolean v0, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->ok:Z

    if-eqz v0, :cond_b

    iget-object v0, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->bounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_b

    .line 258
    iget-object v0, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->label:Ljava/lang/String;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v18, v6

    const/16 v6, 0x20

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 259
    iget-object v0, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v0

    float-to-int v0, v0

    iget-object v2, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    float-to-int v2, v2

    filled-new-array {v0, v2}, [I

    move-result-object v16

    goto :goto_3

    .line 257
    :cond_a
    move-object/from16 v21, v0

    :cond_b
    move/from16 v18, v6

    goto :goto_3

    .line 255
    :cond_c
    move-object/from16 v21, v0

    move/from16 v18, v6

    .line 262
    :goto_3
    if-eqz v16, :cond_e

    .line 263
    const/4 v0, 0x0

    aget v2, v16, v0

    const/4 v0, 0x1

    aget v6, v16, v0

    invoke-virtual {v7, v2, v6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->nodeAt(II)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    move-result-object v0

    .line 264
    if-eqz v0, :cond_e

    .line 265
    iget-object v2, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v6, 0x20

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v7, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->viewId:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v7, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->role:Ljava/lang/String;

    .line 266
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->className:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 253
    :cond_d
    move-object/from16 v21, v0

    move-object/from16 v20, v2

    move/from16 v18, v6

    .line 270
    :cond_e
    :goto_4
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/freebuff/screenagent/Risk;->assess(Lorg/json/JSONObject;Ljava/lang/String;)Lcom/freebuff/screenagent/Risk$Assessment;

    move-result-object v0

    .line 271
    iget-boolean v2, v0, Lcom/freebuff/screenagent/Risk$Assessment;->required:Z

    if-eqz v2, :cond_11

    .line 272
    nop

    .line 273
    iget-object v0, v0, Lcom/freebuff/screenagent/Risk$Assessment;->reasons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 274
    invoke-interface {v4, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_f

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 275
    :cond_f
    goto :goto_5

    .line 273
    :cond_10
    const/16 v18, 0x1

    .line 278
    :cond_11
    if-eqz v18, :cond_17

    .line 279
    iget-object v0, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/freebuff/screenagent/OverlayService;->uiSetTyping(ZLjava/lang/String;)V

    .line 280
    iget-object v0, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0, v13, v4}, Lcom/freebuff/screenagent/OverlayService;->requestConfirmation(Lorg/json/JSONObject;Ljava/util/List;)Lcom/freebuff/screenagent/ConfirmCard$Decision;

    move-result-object v0

    .line 281
    iget-boolean v2, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-nez v2, :cond_16

    sget-object v2, Lcom/freebuff/screenagent/ConfirmCard$Decision;->STOP:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    if-ne v0, v2, :cond_12

    sget-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    .line 285
    :cond_12
    sget-object v2, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    if-ne v0, v2, :cond_15

    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User denied: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v13}, Lcom/freebuff/screenagent/Actions;->describe(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 287
    const-string v2, "Denied at the confirmation prompt."

    const/4 v4, 0x0

    invoke-static {v9, v15, v0, v4, v2}, Lcom/freebuff/screenagent/AgentRunner;->logEntry(ILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 288
    iget-object v2, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " \u2014 denied"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    invoke-virtual {v2, v4, v6}, Lcom/freebuff/screenagent/OverlayService;->uiAddLog(Ljava/lang/String;Z)V

    .line 289
    iget-object v2, v1, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    if-eqz v2, :cond_13

    .line 290
    iget-object v13, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    iget-object v14, v1, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    const-string v18, "denied"

    const-string v19, "Denied by the user."

    move-object v2, v15

    move v15, v9

    move-object/from16 v16, v2

    move-object/from16 v17, v0

    invoke-static/range {v13 .. v19}, Lcom/freebuff/screenagent/LocalLog;->add(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    :cond_13
    iget-object v0, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v2, "The user denied this action at the confirmation prompt. Do not repeat it. Choose a different action or call done."

    const/4 v7, 0x0

    invoke-virtual {v0, v7, v2}, Lcom/freebuff/screenagent/OverlayService;->captureObservation(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 293
    iget-boolean v0, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-eqz v0, :cond_14

    .line 294
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    .line 295
    return-void

    .line 293
    :cond_14
    move-object/from16 v2, v20

    move-object/from16 v0, v21

    const/4 v6, 0x1

    goto/16 :goto_0

    .line 285
    :cond_15
    move-object v2, v15

    const/4 v7, 0x0

    goto :goto_7

    .line 282
    :cond_16
    :goto_6
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    .line 283
    return-void

    .line 278
    :cond_17
    move-object v2, v15

    const/4 v7, 0x0

    .line 301
    :goto_7
    invoke-direct {v1}, Lcom/freebuff/screenagent/AgentRunner;->scopeOk()Z

    move-result v0

    if-nez v0, :cond_18

    .line 302
    invoke-direct {v1, v10}, Lcom/freebuff/screenagent/AgentRunner;->finishError(Ljava/lang/String;)V

    .line 303
    return-void

    .line 307
    :cond_18
    iget-boolean v0, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-eqz v0, :sc2_go

    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    return-void

    :sc2_go
    iget-object v0, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v13}, Lcom/freebuff/screenagent/Actions;->progressLabel(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    invoke-virtual {v0, v6, v4}, Lcom/freebuff/screenagent/OverlayService;->uiSetTyping(ZLjava/lang/String;)V

    .line 308
    const-string v0, "see"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 309
    const-string v4, "wait"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x1

    .line 312
    xor-int/2addr v4, v6

    if-eqz v4, :cond_19

    .line 313
    iget-object v10, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v10}, Lcom/freebuff/screenagent/OverlayService;->hideOverlaysForAction()V

    .line 314
    const-wide/16 v14, 0x5a

    invoke-static {v14, v15}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 317
    :cond_19
    :try_start_4
    invoke-direct {v1, v13}, Lcom/freebuff/screenagent/AgentRunner;->executeAction(Lorg/json/JSONObject;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    move-result-object v10

    iget-boolean v13, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-nez v13, :es_do_stop

    iget-boolean v13, v1, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    if-nez v13, :es_go_on

    :es_do_stop

    if-eqz v4, :es_restore_done

    iget-object v13, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v13}, Lcom/freebuff/screenagent/OverlayService;->restoreOverlaysAfterAction()V

    :es_restore_done

    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    return-void

    :es_go_on

    .line 318
    if-eqz v4, :cond_1a

    iget-boolean v13, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok:Z

    if-eqz v13, :cond_1a

    if-nez v0, :cond_1a

    .line 319
    invoke-direct {v1, v2}, Lcom/freebuff/screenagent/AgentRunner;->settleMs(Ljava/lang/String;)J

    move-result-wide v13

    invoke-static {v13, v14}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    .line 321
    :cond_1a
    if-eqz v4, :cond_1b

    if-eqz v0, :cond_1b

    .line 323
    const-wide/16 v13, 0xbe

    invoke-static {v13, v14}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    .line 325
    :cond_1b
    iget-boolean v13, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok:Z

    if-eqz v13, :cond_1c

    .line 326
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Last action succeeded: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->detail:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_8

    .line 327
    :cond_1c
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Last action failed: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->error:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 328
    :goto_8
    if-eqz v4, :cond_1d

    .line 329
    iget-object v14, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v14, v0, v13}, Lcom/freebuff/screenagent/OverlayService;->buildObservation(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_9

    .line 330
    :cond_1d
    iget-object v14, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v14, v0, v13}, Lcom/freebuff/screenagent/OverlayService;->captureObservation(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_9
    nop

    .line 332
    if-eqz v4, :cond_1e

    :try_start_5
    iget-object v4, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v4}, Lcom/freebuff/screenagent/OverlayService;->restoreOverlaysAfterAction()V

    .line 335
    :cond_1e
    iget-boolean v4, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-eqz v4, :cond_1f

    .line 336
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    .line 337
    return-void

    .line 340
    :cond_1f
    iget-boolean v4, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok:Z

    if-eqz v4, :cond_20

    .line 341
    iget-object v4, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->summary:Ljava/lang/String;

    goto :goto_a

    .line 342
    :cond_20
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->summary:Ljava/lang/String;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, " (failed: "

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v13, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->error:Ljava/lang/String;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, ")"

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 343
    :goto_a
    iget-boolean v13, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok:Z

    iget-boolean v14, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok:Z

    if-eqz v14, :cond_21

    iget-object v14, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->detail:Ljava/lang/String;

    goto :goto_b

    :cond_21
    iget-object v14, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->error:Ljava/lang/String;

    :goto_b
    invoke-static {v9, v2, v4, v13, v14}, Lcom/freebuff/screenagent/AgentRunner;->logEntry(ILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 344
    iget-object v13, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    iget-boolean v14, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok:Z

    if-nez v14, :cond_22

    move v14, v6

    goto :goto_c

    :cond_22
    move v14, v7

    :goto_c
    invoke-virtual {v13, v4, v14}, Lcom/freebuff/screenagent/OverlayService;->uiAddLog(Ljava/lang/String;Z)V

    .line 345
    iget-object v13, v1, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    if-eqz v13, :cond_25

    .line 346
    iget-object v13, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    iget-object v14, v1, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    iget-object v15, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->summary:Ljava/lang/String;

    .line 347
    iget-boolean v6, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok:Z

    if-eqz v6, :cond_23

    const-string v6, "ok"

    goto :goto_d

    :cond_23
    const-string v6, "error"

    :goto_d
    move-object/from16 v18, v6

    iget-boolean v6, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok:Z

    if-eqz v6, :cond_24

    iget-object v6, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->detail:Ljava/lang/String;

    goto :goto_e

    :cond_24
    iget-object v6, v10, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->error:Ljava/lang/String;

    :goto_e
    move-object/from16 v19, v6

    .line 346
    move-object v6, v15

    move v15, v9

    move-object/from16 v16, v2

    move-object/from16 v17, v6

    invoke-static/range {v13 .. v19}, Lcom/freebuff/screenagent/LocalLog;->add(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    :cond_25
    iget-object v2, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    iget v6, v1, Lcom/freebuff/screenagent/AgentRunner;->maxSteps:I

    invoke-virtual {v2, v9, v6, v4}, Lcom/freebuff/screenagent/OverlayService;->uiUpdateHud(IILjava/lang/String;)V

    .line 350
    move-object v4, v0

    move-object/from16 v2, v20

    move-object/from16 v0, v21

    const/4 v6, 0x1

    goto/16 :goto_0

    .line 332
    :catchall_0
    move-exception v0

    if-eqz v4, :cond_26

    iget-object v2, v1, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v2}, Lcom/freebuff/screenagent/OverlayService;->restoreOverlaysAfterAction()V

    .line 333
    :cond_26
    throw v0

    .line 213
    :catch_0
    move-exception v0

    .line 214
    iget-boolean v2, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-eqz v2, :cond_27

    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    goto :goto_f

    .line 215
    :cond_27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Server request failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentApiClient$ApiException;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :api_has_message

    const-string v3, "no message from the server"

    move-object v0, v3

    :api_has_message
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/freebuff/screenagent/AgentRunner;->finishError(Ljava/lang/String;)V

    .line 216
    :goto_f
    return-void

    .line 352
    :cond_28
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 357
    goto :goto_10

    .line 353
    :catchall_1
    move-exception v0

    move-object v4, v0

    .line 354
    const-string v2, "ScreenAgentRunner"

    const-string v3, "Agent task failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 355
    iget-boolean v0, v1, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-eqz v0, :cond_29

    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/AgentRunner;->finishStopped()V

    goto :goto_10

    .line 356
    :cond_29
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Something went wrong ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :fatal_has_message

    const-string v3, "no error message"

    :fatal_has_message
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Check the server log and try again."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/freebuff/screenagent/AgentRunner;->finishError(Ljava/lang/String;)V

    .line 358
    :goto_10
    return-void
.end method

.method private settleMs(Ljava/lang/String;)J
    .locals 4

    .line 598
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "longPress"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_1
    const-string v0, "swipe"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    goto :goto_1

    :sswitch_2
    const-string v0, "pinch"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x7

    goto :goto_1

    :sswitch_3
    const-string v0, "drag"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_4
    const-string v0, "tap"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_5
    const-string v0, "typeText"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_1

    :sswitch_6
    const-string v0, "doubleTap"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_7
    const-string v0, "scroll"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_1

    :sswitch_8
    const-string v0, "pressKey"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    const-wide/16 v0, 0x140

    const-wide/16 v2, 0x1a4

    packed-switch p1, :pswitch_data_0

    .line 608
    const-wide/16 v0, 0xfa

    return-wide v0

    .line 607
    :pswitch_0
    return-wide v2

    .line 606
    :pswitch_1
    const-wide/16 v0, 0x168

    return-wide v0

    .line 605
    :pswitch_2
    return-wide v0

    .line 604
    :pswitch_3
    return-wide v0

    .line 603
    :pswitch_4
    const-wide/16 v0, 0x26c

    return-wide v0

    .line 602
    :pswitch_5
    const-wide/16 v0, 0x1e0

    return-wide v0

    .line 601
    :pswitch_6
    return-wide v2

    .line 600
    :pswitch_7
    const-wide/16 v0, 0x208

    return-wide v0

    .line 599
    :pswitch_8
    return-wide v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4c1288e4 -> :sswitch_8
        -0x361a1933 -> :sswitch_7
        -0x300d11ee -> :sswitch_6
        -0x284fe479 -> :sswitch_5
        0x1bfa3 -> :sswitch_4
        0x2f2d34 -> :sswitch_3
        0x65bacba -> :sswitch_2
        0x68c3f3a -> :sswitch_1
        0x6ce9b27 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private swipePoints(Ljava/lang/String;FII)[F
    .locals 9

    .line 569
    const/4 v0, 0x1

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    int-to-float p3, p3

    .line 570
    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    int-to-float p4, p4

    .line 571
    const/high16 v1, 0x40000000    # 2.0f

    div-float v2, p3, v1

    .line 572
    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, p4

    .line 573
    div-float/2addr p2, v1

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v4

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 578
    const-string v1, "up"

    if-nez p1, :cond_0

    move-object p1, v1

    goto :goto_0

    :cond_0
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x3

    sparse-switch v4, :sswitch_data_0

    :cond_1
    goto :goto_1

    :sswitch_0
    const-string v1, "right"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v5

    goto :goto_2

    :sswitch_1
    const-string v1, "left"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_2

    :sswitch_2
    const-string v1, "down"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v6

    goto :goto_2

    :sswitch_3
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v7

    goto :goto_2

    :goto_1
    const/4 p1, -0x1

    :goto_2
    packed-switch p1, :pswitch_data_0

    .line 587
    add-float p1, v3, p2

    sub-float/2addr v3, p2

    move p2, v3

    move v3, p1

    move p1, v2

    goto :goto_3

    .line 584
    :pswitch_0
    sub-float p1, v2, p2

    add-float/2addr v2, p2

    move p2, v3

    move v8, v2

    move v2, p1

    move p1, v8

    goto :goto_3

    .line 582
    :pswitch_1
    add-float p1, v2, p2

    sub-float/2addr v2, p2

    move p2, v3

    move v8, v2

    move v2, p1

    move p1, v8

    goto :goto_3

    .line 580
    :pswitch_2
    sub-float p1, v3, p2

    add-float/2addr v3, p2

    move p2, v3

    move v3, p1

    move p1, v2

    .line 589
    :goto_3
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr p3, v1

    .line 590
    invoke-static {p3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float/2addr p4, v1

    .line 591
    invoke-static {p4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 592
    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 593
    invoke-static {p4, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v4, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const/4 p3, 0x4

    new-array p3, p3, [F

    aput v2, p3, v6

    aput v1, p3, v0

    aput p1, p3, v5

    aput p2, p3, v7

    .line 589
    return-object p3

    nop

    :sswitch_data_0
    .sparse-switch
        0xe9b -> :sswitch_3
        0x2f24a2 -> :sswitch_2
        0x32a007 -> :sswitch_1
        0x677c21c -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public isActive()Z
    .locals 1

    .line 58
    iget-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    return v0
.end method

.method synthetic lambda$start$2$com-freebuff-screenagent-AgentRunner(Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 102
    invoke-direct {p0, p1, p2}, Lcom/freebuff/screenagent/AgentRunner;->runTask(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 116
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    const-string v0, "service shutdown"

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->stopSource:Ljava/lang/String;

    .line 117
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    .line 118
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->api:Lcom/freebuff/screenagent/AgentApiClient;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentApiClient;->cancelActive()V

    .line 119
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 120
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->cancelWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 121
    return-void
.end method

.method public start(Ljava/lang/String;)Z
    .locals 7

    .line 66
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 67
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return v1

    .line 68
    :cond_1
    iget-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    if-eqz v0, :cond_2

    .line 69
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v0, "The agent is already working. Press Stop first."

    invoke-virtual {p1, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatWithSystemError(Ljava/lang/String;)V

    .line 70
    return v1

    .line 72
    :cond_2
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/Settings;->serverUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 73
    const-string v2, "http://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 74
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v0, "No server URL is set. Open Screen Agent, enter your server URL, and tap \u201cSave & test\u201d first."

    invoke-virtual {p1, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatWithSystemError(Ljava/lang/String;)V

    .line 75
    return v1

    .line 77
    :cond_3
    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object v0

    .line 78
    if-nez v0, :cond_4

    .line 79
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v0, "Accessibility is off. Open Screen Agent, enable the accessibility service, then try again."

    invoke-virtual {p1, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatWithSystemError(Ljava/lang/String;)V

    .line 80
    return v1

    .line 82
    :cond_4
    iget-object v2, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v2}, Lcom/freebuff/screenagent/OverlayService;->isCaptureReady()Z

    move-result v2

    if-nez v2, :cond_5

    .line 83
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v0, "Screen capture is off. Open Screen Agent and tap \u201cAllow screen capture\u201d, then try again."

    invoke-virtual {p1, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatWithSystemError(Ljava/lang/String;)V

    .line 84
    return v1

    .line 86
    :cond_5
    iget-object v2, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v2, v0}, Lcom/freebuff/screenagent/OverlayService;->isWithinScope(Lcom/freebuff/screenagent/AgentAccessibilityService;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 87
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v0, "The current app is not in the allowed app list. Switch to an allowed app or change the list in Screen Agent."

    invoke-virtual {p1, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatWithSystemError(Ljava/lang/String;)V

    .line 88
    return v1

    .line 91
    :cond_6
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentRunner;->conversationSnapshot()Ljava/util/List;

    move-result-object v0

    .line 92
    iget-object v2, p0, Lcom/freebuff/screenagent/AgentRunner;->conversationLock:Ljava/lang/Object;

    monitor-enter v2

    .line 93
    :try_start_0
    iget-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->conversation:Ljava/util/List;

    const-string v4, "user"

    const/16 v5, 0x7d0

    invoke-static {p1, v5}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/freebuff/screenagent/AgentRunner;->message(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    .line 96
    iput-boolean v1, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->stopReason:Ljava/lang/String;

    iput-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->stopSource:Ljava/lang/String;

    .line 97
    iget-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->finalizing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 98
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->taskId:Ljava/lang/String;

    .line 99
    const/4 v1, 0x0

    iput v1, p0, Lcom/freebuff/screenagent/AgentRunner;->maxSteps:I

    .line 101
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v1, p1}, Lcom/freebuff/screenagent/OverlayService;->onTaskStartedUI(Ljava/lang/String;)V

    .line 102
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, p1, v0}, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda3;-><init>(Lcom/freebuff/screenagent/AgentRunner;Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const-string v1, ""

    const/4 v2, 0x0

    const-string v3, "user"

    move-object v4, p1

    const-string v5, "input"

    const-string v6, "Text sent by the user."

    invoke-static/range {v0 .. v6}, Lcom/freebuff/screenagent/LocalLog;->add(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 103
    return v2

    .line 94
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public stopWithError(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :swe_has_message

    const-string p1, "The task stopped."

    :swe_has_message
    iget-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    if-eqz v0, :swe_done

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->stopReason:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->api:Lcom/freebuff/screenagent/AgentApiClient;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentApiClient;->cancelActive()V

    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->cancelPendingConfirmation()V

    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->onStopRequestedUI()V

    :swe_done
    return-void
.end method

.method public stopWithSource(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    if-eqz v0, :sws_done

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentRunner;->stopSource:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->stopReason:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->api:Lcom/freebuff/screenagent/AgentApiClient;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentApiClient;->cancelActive()V

    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->cancelPendingConfirmation()V

    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->onStopRequestedUI()V

    :sws_done
    return-void
.end method

.method public stop()V
    .locals 2

    .line 108
    iget-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->active:Z

    if-nez v0, :cond_0

    return-void

    .line 109
    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->stopReason:Ljava/lang/String;

    const-string v1, "Stop button"

    iput-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->stopSource:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    .line 110
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->api:Lcom/freebuff/screenagent/AgentApiClient;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentApiClient;->cancelActive()V

    .line 111
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->cancelPendingConfirmation()V

    .line 112
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/OverlayService;->onStopRequestedUI()V

    .line 113
    return-void
.end method

.method private scopeOk()Z
    .locals 4

    const/4 v0, 0x0

    :so_again
    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object v1

    iget-object v2, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v2, v1}, Lcom/freebuff/screenagent/OverlayService;->isWithinScope(Lcom/freebuff/screenagent/AgentAccessibilityService;)Z

    move-result v2

    if-nez v2, :so_true

    if-nez v1, :so_false

    iget-boolean v2, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-nez v2, :so_true

    const/16 v2, 0x1388

    if-ge v0, v2, :so_false

    const-wide/16 v2, 0x64

    invoke-static {v2, v3}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    add-int/lit8 v0, v0, 0x64

    goto :so_again

    :so_true
    const/4 v0, 0x1

    return v0

    :so_false
    const/4 v0, 0x0

    return v0
.end method

.method private stepWithRetry(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/freebuff/screenagent/AgentApiClient$ApiException;
        }
    .end annotation

    const/4 v0, 0x0

    :sr_try
    :try_start_sr
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner;->api:Lcom/freebuff/screenagent/AgentApiClient;

    invoke-virtual {v1, p1, p2, p3}, Lcom/freebuff/screenagent/AgentApiClient;->step(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    return-object v1
    :try_end_sr
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_sr .. :try_end_sr} :sr_catch

    :sr_catch
    move-exception v1

    iget-boolean v2, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-nez v2, :sr_throw

    const/4 v2, 0x3

    if-ge v0, v2, :sr_throw

    iget v2, v1, Lcom/freebuff/screenagent/AgentApiClient$ApiException;->status:I

    const/16 v3, 0x1f8

    if-eq v2, v3, :sr_short

    const/16 v3, 0x1ad

    if-eq v2, v3, :sr_long

    iget-object v2, v1, Lcom/freebuff/screenagent/AgentApiClient$ApiException;->code:Ljava/lang/String;

    const-string v3, "NETWORK"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :sr_throw

    :sr_short
    const/16 v4, 0x7d0

    goto :sr_delay

    :sr_long
    const/16 v4, 0x1388

    :sr_delay
    shl-int v5, v4, v0

    add-int/lit8 v0, v0, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Server problem ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/freebuff/screenagent/AgentApiClient$ApiException;->code:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "). Retry "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " of 3 in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-int/lit16 v3, v5, 0x3e8

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " s."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/freebuff/screenagent/AgentRunner;->service:Lcom/freebuff/screenagent/OverlayService;

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v4}, Lcom/freebuff/screenagent/OverlayService;->uiAddLog(Ljava/lang/String;Z)V

    :sr_wait
    iget-boolean v2, p0, Lcom/freebuff/screenagent/AgentRunner;->stopRequested:Z

    if-nez v2, :sr_throw

    if-lez v5, :sr_try

    const-wide/16 v6, 0x64

    invoke-static {v6, v7}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    add-int/lit8 v5, v5, -0x64

    goto :sr_wait

    :sr_throw
    throw v1
.end method
