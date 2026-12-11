Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024405;
	b=iUj4i0HfHXD7SiVxZBfVCQw4HsfJJZFUOvVFF9gdTUOLZHo7UNqHv2xxfVUSf4mH6XsF
	 oDfBPq+gceVHIDAPpE/FmXmk8/lyWJBncPY3qOHBQpucBzDK/eN8dpfyu6maRJHryrzEB
	 1V/BKiHTqgcFYvBejA0VtiyGDqy6nv/kkqwiwi4lm0oqu/eRX9mQ3rkdPzIABWqGdbt5a
	 pHXNOpBlLe+j+sfY8Oj8zBSQDD67T+lMTRG+krjIa7gaR5c54t0HrOFBbK+YeZkE0pGHg
	 MqwVjrs0nXnORP2f6rODeG9r8RS1Gdx9hYfyK2HIFfX8oGTPS/l5A2no0Ziq0bW6mpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CnwZCz6m/Y8Pnw0Uf6Hs1Jd7D64ybdGk2Jz270XIGck=;
	b=dBG6RvqbOytTWi0tty94DfjyYXP2okhG2fqp09Un6CEQJqWRTyuHppKLzsVrG1JhqwaL
	 D04yZ4KN9LGK+3HdjXskriFrOwAJ1anHjdRMAOKS32PTDwdzxMC1ilDZRQK7YlEM3nQ+c
	 5PWiM3vQACyz8yFrRTuq4SyKkhQoqaNMm/NPSv8e8E/dWTFWD7vWKaqTUBKw8Ql/WgOzZ
	 OG5Ajs/29UFXgveK8qCnw1rccqV7oyeTtmhJdXA/SYHk6CoYRa03mzw7xwNscKM9qKa/+
	 nvzDbwQn6KamGp6ZelLn7pPctQA82CDGvJ6Uk5D3RmRmzq7K5QTh7z2b8S1OE/LUHqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSTNCbjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BC4606A31A;
	Fri, 11 Dec 2026 21:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSTNCbjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1C51F01562;
	Fri, 11 Dec 2026 21:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024405;
	bh=CnwZCz6m/Y8Pnw0Uf6Hs1Jd7D64ybdGk2Jz270XIGck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dSTNCbjZ6Joyf2bWSpIelGo0jzfoCFXgeyDly28gKB61zM0x8LOjrkQf678u+jHqn
	 3wp2tpwFK1hclJoBcyUbVM4efb3TEn3wFGkvxDkycbt+46d0unQuIhFEqKSN5FbeVw
	 o0rczm/tllnEOJIOAQdN8eDslu+cjhzhvndWiSkNJTDMCXKC/BinsJgt588r7iaP3N
	 cPdllEPxkBC5gpDhZYlvTl60+37FBCaPlgn09ZycAkAvvt5jip/10oZ1DRHFWX5hMf
	 CRSQM++yI3bQWWm+o5sLBW/rXl6ymtU43bSLeMKAhlbNtRSzwR9J3N9jZdYCFgZbxI
	 nRpaObFLDxzdQ==
Message-ID: <sashiko-outbox-264629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/14] net: ipa: add support for IPA v2.x commands
 and table init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-6-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-6-262afa3b27bc@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:26:44 +0000

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [High] net: ipa: QMI_DATA_LEN fields declared as u8 instead of u32
- [High] net: ipa: local QRTR socket can spoof modem service to bypass
  filter check
- [Medium] net: ipa: UAF of wan_filters_work and client_handle in
  ipa_qmi_teardown()
- [Medium] net: ipa: UAF of init_driver_work on ipa_qmi_setup() error
  unwind
- [Medium] net: ipa: ipa_qmi_teardown() cancels wan_filters_work before
  server release
- [Medium] net: ipa: ipa_qmi_setup() error path leaks scheduled
  init_driver_work
- [Medium] net: ipa: ipa_server_install_filter_rule() blocks server wq
  on QMI wait
- [Medium] net: ipa: ipa_server_filter_notif() reads uninitialized stack
  rsp
- [Medium] net: ipa: ipa_table_reset() fails to reprogram v2.x SRAM
  filter tables
- [Medium] net: ipa: ipa_table_install_filter_rules() leaks DMA buffers
  on timeout
- [Medium] net: ipa: ipa_hdr_proc_ctx_setup() writes v2.6L PROC_CTX and
  host-endian
- [Medium] net: ipa: ipa_trans_commit_wait() ignores cancelled BAM
  transactions
- [Medium] net: ipa: missing modem_sq validity check in QMI filter rule
  handlers
- [Low] net: ipa: large QMI structs allocated on stack in filter-rule
  handlers
- [Low] net: ipa: host-endian DMA writes in ipa_hdr_proc_ctx_setup()
- [Low] net: ipa: ipa_cmd_dma_shared_mem_add() v2.flags contradicts
  comment
- [Low] net: ipa: ipa_qmi_wan_filters_install() schedules no-op work on
  IPA v3.0+
--

commit 116659633cbb1ec0a62dee5a431a2ccbd55c88b6
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x commands and table init

This commit adds 32-bit IPA v2.x command payloads, DMA-coherent filter
and route table initialization and reset paths, and QMI filter-rule
handling for IPA v2.x modems.

> diff --git a/drivers/net/ipa/ipa_cmd.c b/drivers/net/ipa/ipa_cmd.c
> index 920676953acfc..43c63b1736354 100644
> --- a/drivers/net/ipa/ipa_cmd.c
> +++ b/drivers/net/ipa/ipa_cmd.c

[ ... ]

> @@ -109,14 +133,37 @@ struct ipa_cmd_ip_packet_init {
>  #define DMA_SHARED_MEM_OPCODE_SKIP_CLEAR_FMASK		GENMASK(8, 8)
>  #define DMA_SHARED_MEM_OPCODE_CLEAR_OPTION_FMASK	GENMASK(10, 9)
> =20
> -struct ipa_cmd_hw_dma_mem_mem {
> -	__le16 clear_after_read; /* 0 or DMA_SHARED_MEM_CLEAR_AFTER_READ */
> -	__le16 size;
> -	__le16 local_addr;
> -	__le16 flags;
> -	__le64 system_addr;
> +union ipa_cmd_hw_dma_mem_mem {
> +	struct {
> +		__le16 reserved;
> +		__le16 size;
> +		__le32 system_addr;
> +		__le16 local_addr;
> +		__le16 flags; /* the least significant 14 bits are reserved */
> +		__le32 padding;
> +	} v2;

[ ... ]

> @@ -543,8 +628,9 @@ void ipa_cmd_dma_shared_mem_add(struct ipa_trans *tra=
ns, u32 offset, u16 size,
>  	 * since both values are 0 we won't bother OR'ing them in.
>  	 */
>  	flags =3D toward_ipa ? 0 : DMA_SHARED_MEM_FLAGS_DIRECTION_FMASK;
> -	payload->flags =3D cpu_to_le16(flags);
> -	payload->system_addr =3D cpu_to_le64(addr);
> +	CMD_FIELD(version, payload, flags) =3D cpu_to_le16(flags);
> +
> +	SET_DMA_FIELD(version, payload, system_addr, addr);

[Severity: Low]
Does the v2.flags comment contradict ipa_cmd_dma_shared_mem_add()?

DMA_SHARED_MEM_FLAGS_DIRECTION_FMASK is GENMASK(0, 0), which falls inside
the least significant 14 bits documented as reserved on v2.flags.  All
current callers pass toward_ipa =3D true so flags is 0, but any future
toward_ipa =3D false caller on IPA v2.x would either write into a reserved
bit or rely on an inaccurate comment.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index d771f3a71f94f..cd2320026fec3 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c

[ ... ]

> @@ -229,7 +248,352 @@ static void ipa_server_driver_init_complete(struct =
qmi_handle *qmi,

[ ... ]

> +static void ipa_server_filter_notif(struct ipa *ipa, u32 source_pipe,
> +				    const struct ipa_install_fltr_rule_req *req)
> +{
> +	struct ipa_qmi *ipa_qmi =3D &ipa->qmi;
> +	struct ipa_fltr_installed_notif_req notif =3D { };
> +	struct sockaddr_qrtr modem_sq;
> +	struct qmi_response_type_v01 rsp;

[ ... ]

> +	/* On success qmi_txn_wait() returns the number of decoded bytes */
> +	ret =3D qmi_txn_wait(&txn, msecs_to_jiffies(1000));
> +	if (ret < 0)
> +		dev_warn(ipa->dev, "filter notification not acknowledged: %d\n",
> +			 ret);
> +	else if (rsp.result !=3D QMI_RESULT_SUCCESS_V01)
> +		dev_warn(ipa->dev,
> +			 "modem rejected filter notification: result %u error %u\n",
> +			 rsp.result, rsp.error);
> +}

[Severity: Medium]
Can ipa_server_filter_notif() read uninitialized stack memory from rsp?

qmi_decode_message() does not zero c_struct and returns >=3D 0 if a
QMI_RESPONSE payload is empty or omits TLV 0x02.  In that case, rsp.result
and rsp.error are evaluated and logged uninitialized; zero-initializing
rsp =3D { } avoids this.

[ ... ]

> +static void ipa_qmi_install_wan_filters(struct ipa *ipa)
> +{
> +	struct ipa_qmi *ipa_qmi =3D &ipa->qmi;
> +	struct ipa_install_fltr_rule_req *req;
> +	struct sockaddr_qrtr modem_sq;
> +	struct ipa_install_fltr_rule_rsp rsp =3D { };

[Severity: Low]
Are these large QMI structs safe to allocate on the stack?

struct ipa_install_fltr_rule_rsp and struct ipa_fltr_installed_notif_req
are each 520 bytes.  ipa_server_install_filter_rule() places rsp on the
stack and calls single-caller ipa_server_filter_notif(), which places
notif and txn on the stack; when inlined or under KASAN, the combined
frame can exceed 1024 bytes and trigger -Wframe-larger-than warnings on
32-bit ARM.  Heap-allocating them with kzalloc_obj(), as req already does
here, avoids the stack growth.

[ ... ]

> +void ipa_qmi_wan_filters_install(struct ipa *ipa)
> +{
> +	if (ipa->version =3D=3D IPA_VERSION_2_6L)
> +		return;
> +
> +	schedule_work(&ipa->qmi.wan_filters_work);
> +}

[Severity: Low]
Should this check ipa->version >=3D IPA_VERSION_2_6L instead of =3D=3D?

ipa_open() calls ipa_qmi_wan_filters_install() on every IPA version, so
IPA v3.0+ platforms schedule wan_filters_work only for
ipa_qmi_install_wan_filters() to return immediately on
ipa->version > IPA_VERSION_2_6L.

> +static void ipa_server_install_filter_rule(struct qmi_handle *qmi,
> +					   struct sockaddr_qrtr *sq,
> +					   struct qmi_txn *txn,
> +					   const void *decoded)
> +{

[ ... ]

> +	ipa_qmi_modem_sq_get(ipa_qmi, &modem_sq);
> +	if (sq->sq_node !=3D modem_sq.sq_node) {
> +		dev_warn(ipa->dev,
> +			 "rejecting filter rule request from node %u\n",
> +			 sq->sq_node);
> +		return;
> +	}

[Severity: Medium]
Can a zeroed modem_sq falsely match a remote QRTR node 0 here and cause
-EINVAL sends?

ipa_qmi->modem_sq is zeroed at init and cleared by ipa_server_bye(),
leaving sq_family =3D=3D 0 and sq_node =3D=3D 0.  Remote QRTR transports al=
low
node ID 0 (used by Qualcomm MPSS), so a request from node 0 passes this
check while the modem service is absent, and ipa_server_filter_notif() and
ipa_qmi_install_wan_filters() then call qmi_send_request() with
sq_family =3D=3D 0, which qrtr_sendmsg() rejects with -EINVAL.  Checking
modem_sq.sq_family =3D=3D AF_QIPCRTR in ipa_qmi_modem_sq_get() (or its
callers) prevents both.

[ ... ]

> +	/* Now tell the modem the rules are in place.  This is a separate
> +	 * request in the other direction and must follow the response.
> +	 */
> +	if (ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]) {
> +		u32 pipe;
> +
> +		pipe =3D ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]->endpoint_id;
> +		ipa_server_filter_notif(ipa, pipe, req);
> +	}

[Severity: Medium]
Does calling ipa_server_filter_notif() synchronously here block the server
workqueue for up to one second?

qmi_handle_init() creates a single-threaded ordered workqueue, so sleeping
in qmi_txn_wait() inside ipa_server_filter_notif() stalls all subsequent
server requests and QRTR BYE notifications while waiting for the modem.
This also contradicts the commit message statement that client-handle
sends from the server workqueue now run on a workqueue instead of
blocking.

[ ... ]

> @@ -451,9 +846,11 @@ ipa_client_new_server(struct qmi_handle *qmi, struct=
 qmi_service *svc)
> =20
>  	ipa_qmi =3D container_of(qmi, struct ipa_qmi, client_handle);
> =20
> +	mutex_lock(&ipa_qmi->modem_sq_lock);
>  	ipa_qmi->modem_sq.sq_family =3D AF_QIPCRTR;
>  	ipa_qmi->modem_sq.sq_node =3D svc->node;
>  	ipa_qmi->modem_sq.sq_port =3D svc->port;
> +	mutex_unlock(&ipa_qmi->modem_sq_lock);

[Severity: High]
Can an unprivileged local QRTR socket spoof IPA_MODEM_SERVICE_SVC_ID to
bypass the modem-node check in ipa_server_install_filter_rule()?

Any unprivileged process in init_net can open an AF_QIPCRTR socket and
send QRTR_TYPE_NEW_SERVER for IPA_MODEM_SERVICE_SVC_ID.  Because
ipa_client_new_server() does not reject svc->node =3D=3D qmi->sq.sq_node, it
overwrites ipa_qmi->modem_sq with the local AP node, letting that process
pass the sq->sq_node !=3D modem_sq.sq_node check and reprogram live IPA
v2.x uplink filter tables.  Rejecting local-node services and requests
(node =3D=3D qmi->sq.sq_node) in both ipa_client_new_server() and
ipa_server_install_filter_rule() closes this bypass.

[ ... ]

> +	ret =3D qmi_add_lookup(&ipa_qmi->client_handle, IPA_MODEM_SERVICE_SVC_I=
D,
> +			     IPA_MODEM_SVC_VERS, IPA_MODEM_SERVICE_INS_ID);
> +	if (ret)
> +		goto err_client_handle_release;
> =20
>  	/* The server handle is used to handle the DRIVER_INIT_COMPLETE
>  	 * request on the first modem boot.  It also receives the
> @@ -479,43 +911,26 @@ int ipa_qmi_setup(struct ipa *ipa)
>  	 * sent over the server handle if requested.
>  	 */
>  	ret =3D qmi_handle_init(&ipa_qmi->server_handle,
> -			      IPA_QMI_SERVER_MAX_RCV_SZ, &ipa_server_ops,
> +			      max_recv, &ipa_server_ops,
>  			      ipa_server_msg_handlers);
>  	if (ret)
> -		return ret;
> +		goto err_client_handle_release;
> =20
>  	ret =3D qmi_add_server(&ipa_qmi->server_handle, IPA_HOST_SERVICE_SVC_ID,
>  			     IPA_HOST_SVC_VERS, IPA_HOST_SERVICE_INS_ID);
>  	if (ret)
>  		goto err_server_handle_release;

[Severity: Medium]
Can moving qmi_add_lookup() ahead of server_handle setup cause a
use-after-free of init_driver_work on the error path?

CPU0                                CPU1
ipa_qmi_setup()
  qmi_add_lookup(&client_handle, ...)
                                    ipa_client_new_server()
                                      schedule_work(&init_driver_work)
  qmi_add_server(&server_handle, ...) -> error
  qmi_handle_release(&client_handle)
  memset(&client_handle, 0, ...)
ipa_probe()
  kfree(ipa)
                                    ipa_client_init_driver_work()
                                      qmi_txn_init(&client_handle, ...)
                                        <-- use-after-free

Deferring qmi_add_lookup() until after qmi_add_server() succeeds keeps
client_handle initialized for server callbacks without allowing
init_driver_work to be scheduled before setup completes.

>  	return 0;
> =20
> -err_client_handle_release:
> -	/* Releasing the handle also removes registered lookups */
> -	qmi_handle_release(&ipa_qmi->client_handle);
> -	memset(&ipa_qmi->client_handle, 0, sizeof(ipa_qmi->client_handle));
>  err_server_handle_release:
>  	/* Releasing the handle also removes registered services */
>  	qmi_handle_release(&ipa_qmi->server_handle);
>  	memset(&ipa_qmi->server_handle, 0, sizeof(ipa_qmi->server_handle));
> +err_client_handle_release:
> +	/* Releasing the handle also removes registered lookups */
> +	qmi_handle_release(&ipa_qmi->client_handle);
> +	memset(&ipa_qmi->client_handle, 0, sizeof(ipa_qmi->client_handle));

[Severity: Medium]
Does err_client_handle_release leak a scheduled init_driver_work when
server_handle setup fails?

If qrtr_ns delivers NEW_SERVER after qmi_add_lookup() succeeds,
ipa_client_new_server() schedules init_driver_work.  Because
err_client_handle_release never calls cancel_work_sync(&init_driver_work),
the worker can still run against the zeroed client_handle and freed struct
ipa after ipa_probe() unwinds.

> @@ -524,10 +939,16 @@ int ipa_qmi_setup(struct ipa *ipa)
>  void ipa_qmi_teardown(struct ipa *ipa)
>  {
>  	cancel_work_sync(&ipa->qmi.init_driver_work);
> +	cancel_work_sync(&ipa->qmi.wan_filters_work);

[Severity: Medium]
Can ipa_server_install_filter_rule() re-queue wan_filters_work after
cancel_work_sync() returns here?

CPU0                                CPU1 (server_handle.wq)
ipa_qmi_teardown()
  cancel_work_sync(&wan_filters_work)
                                    ipa_server_install_filter_rule()
                                      ipa_qmi_wan_filters_install()
                                        schedule_work(&wan_filters_work)
  qmi_handle_release(&server_handle)
  qmi_handle_release(&client_handle)
  memset(&client_handle, 0, ...)
ipa_remove()
  kfree(ipa)
                                    ipa_qmi_wan_filters_work()
                                      qmi_txn_init(&client_handle, ...)
                                        <-- use-after-free

Cancelling wan_filters_work after qmi_handle_release(&server_handle) and
before qmi_handle_release(&client_handle) prevents the use-after-free.

> -	qmi_handle_release(&ipa->qmi.client_handle);
> -	memset(&ipa->qmi.client_handle, 0, sizeof(ipa->qmi.client_handle));
> -
> +	/*
> +	 * Release the server handle first: releasing it drains its
> +	 * workqueue, so no server callback can still be running - and
> +	 * using the client handle - when the client handle goes away.
> +	 */
>  	qmi_handle_release(&ipa->qmi.server_handle);
>  	memset(&ipa->qmi.server_handle, 0, sizeof(ipa->qmi.server_handle));
> +
> +	qmi_handle_release(&ipa->qmi.client_handle);
> +	memset(&ipa->qmi.client_handle, 0, sizeof(ipa->qmi.client_handle));
>  }

[Severity: Medium]
Does releasing server_handle and client_handle after cancelling the work
items leave both wan_filters_work and init_driver_work open to
re-queuing?

While qmi_handle_release(&server_handle) drains server_handle.wq, an
active ipa_server_install_filter_rule() callback can still schedule
wan_filters_work before client_handle is zeroed and ipa_remove() frees
struct ipa.  Moving qmi_handle_release(&client_handle) after
server_handle release also widens the window in which client_handle.wq
can re-schedule init_driver_work after cancel_work_sync(&init_driver_work)
has already returned.

> diff --git a/drivers/net/ipa/ipa_qmi_msg.h b/drivers/net/ipa/ipa_qmi_msg.h
> index 1924ac2dfa905..06e080c446bbe 100644
> --- a/drivers/net/ipa/ipa_qmi_msg.h
> +++ b/drivers/net/ipa/ipa_qmi_msg.h

[ ... ]

> +struct ipa_install_fltr_rule_req {
> +	u8 filter_spec_list_valid;
> +	u8 filter_spec_list_len;
> +	struct ipa_filter_spec filter_spec_list[IPA_QMI_MAX_FILTERS];
> +};

[ ... ]

> +struct ipa_install_fltr_rule_rsp {
> +	struct qmi_response_type_v01 rsp;
> +	u8 filter_handle_list_valid;
> +	u8 filter_handle_list_len;
> +	struct ipa_filter_handle filter_handle_list[IPA_QMI_MAX_FILTERS];
> +};

[ ... ]

> +struct ipa_fltr_installed_notif_req {
> +	u32 source_pipe_index;
> +	u16 install_status;
> +	u8 filter_index_list_len;
> +	struct ipa_filter_handle_index filter_index_list[IPA_QMI_MAX_FILTERS];
> +};

[Severity: High]
Should these three QMI_DATA_LEN fields be u32 instead of u8?

qmi_encode() and qmi_decode() unconditionally access 4 bytes for
QMI_DATA_LEN regardless of elem_size:

drivers/soc/qcom/qmi_encdec.c:qmi_encode() {
    ...
		case QMI_DATA_LEN:
			memcpy(&data_len_value, buf_src, sizeof(u32));
			data_len_sz =3D temp_ei->elem_size =3D=3D sizeof(u8) ?
					sizeof(u8) : sizeof(u16);
    ...
}

Because each u8 length field sits right before padding and a 4-byte
aligned array, qmi_decode() overwrites adjacent bytes and qmi_encode()
reads into element 0.  In ipa_server_filter_notif(),
filter_index_list[0].filter_handle is always 1, so the 4-byte read yields
(1 << 16) | count, exceeding IPA_QMI_MAX_FILTERS and failing qmi_encode()
with -EINVAL on every non-empty notification.  Changing the three fields
to u32 and setting .elem_size =3D sizeof(u8) in ipa_qmi_msg.c preserves the
1-byte wire length.

> diff --git a/drivers/net/ipa/ipa_table.c b/drivers/net/ipa/ipa_table.c
> index bed0304d71ecd..2d26e39cb725c 100644
> --- a/drivers/net/ipa/ipa_table.c
> +++ b/drivers/net/ipa/ipa_table.c

[ ... ]

> @@ -340,6 +371,28 @@ void ipa_table_reset(struct ipa *ipa, bool modem)
>  	if (ret)
>  		dev_err(dev, "error %d resetting route table for %s\n",
>  				ret, ee_name);
> +
> +	/*
> +	 * On IPA v2.x the default downlink filter and the route table
> +	 * entries live in AP-owned memory, and the reset above cleared
> +	 * them.  setup_complete stays true across a modem SSR, so
> +	 * ipa_table_setup() will not run again; restore the defaults
> +	 * here.  The modem reinstalls its own rules via QMI when it
> +	 * comes back up.
> +	 */
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		ret =3D ipa_v2_dl_setup(ipa);
> +		if (ret)
> +			dev_err(dev, "error %d restoring v2.x DL defaults\n",
> +				ret);
> +
> +		ret =3D ipa_ap_route_setup(ipa);
> +		if (ret)
> +			dev_err(dev, "error %d restoring v2.x route defaults\n",
> +				ret);
> +	}

[Severity: Medium]
Does ipa_table_reset() actually restore the v2.x default downlink filter
in IPA SRAM?

ipa_filter_reset() overwrites the modem TX pipe filter slot in
IPA_MEM_V4_FILTER and IPA_MEM_V6_FILTER in IPA SRAM with the zero rule.
Unlike ipa_ap_route_setup(), ipa_v2_dl_setup() only updates the host DRAM
shadow tables (filter_table_virt and filter_table_virt_v6) without
submitting an IPA command, so after a modem SSR all downlink packets are
dropped until the modem sends a QMI INSTALL_FILTER_RULE request.

[ ... ]

> +	ctx =3D ipa->proc_ctx_virt;
> +	ctx[0] =3D 1 | (1 << 8) | (IPA_QMAP_HDR_LEN << 16);	/* HDR_ADD */
> +	ctx[1] =3D (u32)ipa->hdr_table_addr;
> +	ctx[2] =3D 0;						/* END */

[Severity: Low]
Should ctx be __le32 * with cpu_to_le32() writes here?

proc_ctx_virt is coherent DMA memory read by little-endian IPA hardware,
so plain u32 writes produce byte-swapped descriptors on big-endian
kernels.

> +	ipa_cmd_hdr_init_system_add(trans, ipa->hdr_table_addr);
> +	ipa_cmd_register_write_add(trans, IPA_SYS_PKT_PROC_CNTXT_BASE,
> +				   (u32)ipa->proc_ctx_addr,
> +				   ~(IPA_PROC_CTX_ALIGN - 1), false);

[Severity: Medium]
Should ipa_hdr_proc_ctx_setup() be skipped on IPA v2.6L and v2.0?

ipa_table_install_filter_rules() invokes ipa_hdr_proc_ctx_setup() for all
versions <=3D IPA_VERSION_2_6L, unconditionally writing register 0x5d8
(IPA_SYS_PKT_PROC_CNTXT_BASE) and overwriting the system header table
even though IPA v2.6L and v2.0 have no PROC_CTX hardware block and
ipa_rt_rule_write_match_all() is called with proc_ctx =3D false.  As noted
above, ctx[0..2] are also written in host byte order rather than little
endian.

[ ... ]

> +	ret =3D ipa_trans_commit_wait(trans);
> +	if (ret)
> +		goto out_power_put;

[Severity: Medium]
Does jumping to out_power_put on commit failure leak the replaced DMA
rule buffers and break retries?

Struct ipa already holds the newly allocated modem_flt_rule_virt[] and
dl_flt_rule_virt buffers, so returning via out_power_put drops the only
references to old_virt[] and dl_old_virt permanently.  In addition,
ipa->hdr_table_virt remains non-NULL after the failed commit, so later
calls return early in ipa_hdr_proc_ctx_setup() without re-issuing
IPA_CMD_HDR_INIT_SYSTEM or writing IPA_SYS_PKT_PROC_CNTXT_BASE.

> +	/* The hardware filter tables now point at the new rule buffers;
> +	 * free the replaced ones.  (If the commit above had failed the
> +	 * hardware might still reference the old buffers, so they are
> +	 * kept in that case.)
> +	 */
> +	for (i =3D 0; i < 2; i++) {
> +		if (count[i] && old_virt[i])
> +			dma_free_coherent(ipa->dev, old_size[i], old_virt[i],
> +					  old_addr[i]);
> +	}
> +	if (dl_old_virt)
> +		dma_free_coherent(ipa->dev, dl_old_size, dl_old_virt,
> +				  dl_old_addr);

[Severity: Medium]
Can this free old_virt[] and dl_old_virt while IPA hardware still
references them if the BAM command transaction was cancelled?

When dmaengine_prep_slave_single() or dmaengine_submit() fails in
bam_trans_commit(), bam_channel_trans_cancel() ->
ipa_channel_trans_cancel_pending() marks trans->cancelled =3D true and
schedules NAPI, which completes trans->completion via
ipa_trans_complete().  Because ipa_trans_commit_wait() never checks
trans->cancelled, it returns 0, causing ipa_table_install_filter_rules()
to free the old rule buffers even though SRAM was not updated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D6
