Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734029;
	b=G0a/5ULebEwIY4I8ZrO+O8v6IMKSGra6fGOu6VUN3VrwovZN6xhXAkAW5Oqutxmr/q+Z
	 JP8KuWQFswlMwNK/Z6D3C3COSG5iUR091XTNQILcjkgGfpFfTeYtug8GC5DqHZBJ0aon+
	 +ngdwFioO0bKeG8WEzS8VRMNAW0PpjuJ1LfoASSopEnyRfH6LEZ3j3Ttf+dv5Trff9taO
	 4lE6IwHsSGg7/yU0c/dBltctzxbbw4Uw1AsX/fo3arNJ7u1HQ2tFnGfOz+t+aGVN9icga
	 Ra69RvfTOyNnVCBs2dQ1dE6GognnzRJjnHZ3n+eplzJIYN5J/eLZj6eqsB/4Kmp3e1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734029;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WiLXODoYAENgrhgs+e1Du9PeYKAR52umH2GY1doC7ro=;
	b=vVarkatLl+CV4NP2hwm+a2ZTzeImJboulSkStHDaOeQLnMU0UB+lOt00l2hEUj8QE6UE
	 MtdBRNDtPk5IkIEpXNU6HSr7OO/mUGux0lRzBiUIW5d2JcTxwYTx6OljfiZkOLxbjtZxk
	 uLNSCI5A97VJpm1PaGq3EGsBn8vo0BhLf1gjofzma11WOjwAgRs1oNvY7gZgM5n4AVA1c
	 truo4Dge3A8N2Kmq6+W/qPDgpJZLoTq7shuqG7B3AyRZ5B/EFMkyw5rGg/khJua1ypbRv
	 oZGCLDklw5vasnR8EL59/TkL39TD81J1S6c7J5wLM+vAhoKRYygvLeCQaNnd44Wht7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z48JjpPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A64D606A697;
	Tue,  8 Dec 2026 12:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z48JjpPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89501F00A14;
	Tue,  8 Dec 2026 12:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734029;
	bh=WiLXODoYAENgrhgs+e1Du9PeYKAR52umH2GY1doC7ro=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z48JjpPLlrQa7yujNegEUTsDCAwMLGUeZsX8Gv6IJyCAFP6W1fDXDMHAkdHQEXFsG
	 fO0QPED+OE1/QIOeC8RVkmGcVIi+EZs2CFjG6Nkj7r0LdNgzRsAEPOrOmTKFBuNzwa
	 ayQe9nU2HqISvMaC8yMRc1kkOjwLdHfV3r0vM3amHKZlijWYkCkcnKKp4p3seMDnYs
	 izmup14FNBLPXh3v7FF8kFSB+614EKyg6ZqTs9dbN4n7X3ftKA+LnkOhT1AgKQ7yDS
	 39fxW/jMImDM3+sZEj6dv9BWqwj+rVBzdZ0hFq450lcWICjEyNs9iqz1pROIfyMHep
	 JxlLxXoNberRQ==
Message-ID: <sashiko-outbox-256512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/16] net: ipa: add WAN filter rule handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-11-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-11-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:47:08 +0000

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] net: ipa: use-after-free of client_handle in ipa_qmi_teardown()
- [High] net: ipa: unsynchronized command channel access during filter
  install
- [High] net: ipa: unprivileged local QRTR user can reprogram IPA filter
  rules
- [High] net: ipa: QMI_DATA_LEN fields declared as u8 instead of u32
- [High] net: ipa: ipa_table_install_filter_rules() frees live DL rule
  buffer on OOM
- [Medium] net: ipa: blocking QMI RPC under rtnl_lock() and modem_sq
  race in ipa_open()
- [Medium] net: ipa: ipa_qmi_setup() exposes server_handle before
  client_handle init
- [Medium] net: ipa: ipa_server_install_filter_rule() reports success on
  failure
- [Medium] net: ipa: ipa_table_install_filter_rules() returns
  non-negative on OOM
- [Medium] net: ipa: ipa_table_install_filter_rules() drops -ENOMEM on
  alloc failure
- [Medium] net: ipa: ipa_table_install_filter_rules() leaks old DMA
  filter rule buffers
- [Medium] net: ipa: ipa_hdr_proc_ctx_setup() writes v2.6L PROC_CTX and
  host-endian
- [Medium] net: ipa: unsynchronized modem_sq reads in ipa_open() and
  filter handlers
- [Medium] net: ipa: undersized buffer lengths passed to QMI filter send
  helpers
- [Medium] net: ipa: client QMI waits in server callback block wq and
  race teardown
- [Medium] net: ipa: ipa_table_reset() clears v2.x route and DL filter
  defaults on SSR
- [Low] net: ipa: empty commit changelog and unrelated
  init_modem_driver_req() fixes
- [Low] net: ipa: ipa_server_filter_notif() ignores QMI response result
--

commit f9d8e49b372fab93145b2a284942fa8c219f9949
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add WAN filter rule handling
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
This isn't a runtime bug, but the commit message has no changelog body for
a 1211-line change covering QMI 0x23/0x24/0x27 handling, the IPA v2.6L
exception, route table initialization, QMAP mux changes, and default
downlink setup.

In addition, the ipa_mem_find() NULL checks and the req.zip_tbl_info.end
fix in init_modem_driver_req() are unrelated fixes for commit "net: ipa:
add support for IPA v2.x in the driver's QMI interface" and commit "net:
ipa: add support for IPA v2.x memory map", and should be folded into those
commits or split out so bisection stays clean.

> diff --git a/drivers/net/ipa/ipa_modem.c b/drivers/net/ipa/ipa_modem.c
> index d84c1dbd3b1a8..67d81e7954dd0 100644
> --- a/drivers/net/ipa/ipa_modem.c
> +++ b/drivers/net/ipa/ipa_modem.c
> @@ -71,6 +71,12 @@ static int ipa_open(struct net_device *netdev)
> =20
>  	netif_start_queue(netdev);
> =20
> +	/* The stock AP installs the WAN downlink filters when the interface
> +	 * comes up; do the same so a modem call-setup filter reset cannot
> +	 * leave the modem without them.
> +	 */
> +	ipa_qmi_wan_filters_install(ipa);
> +
>  	(void)pm_runtime_put_autosuspend(dev);
> =20
>  	return 0;

[Severity: Medium]
Can calling ipa_qmi_wan_filters_install() synchronously from ipa_open()
stall rtnl_lock() for up to a second and race with modem_sq updates?

ipa_open() is ndo_open and runs under rtnl_lock().
ipa_qmi_install_wan_filters() passes &ipa_qmi->modem_sq directly to
qmi_send_request() without locking or checking modem_ready, then waits up
to 1000 ms in qmi_txn_wait().  If the modem crashes during open,
ipa_modem_crashed() -> ipa_modem_stop() -> unregister_netdev() blocks on
rtnl_lock() while ipa_open() waits for the full timeout.  Deferring WAN
filter installation to a work item cancelled on teardown/stop and
protecting modem_sq avoids both the RTNL stall and the race.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index 57f15a25e4aef..da59e3765ffe7 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c

[ ... ]

> +static void ipa_server_filter_notif(struct ipa *ipa, u32 source_pipe,
> +				    const struct ipa_install_fltr_rule_req *req)
> +{
> +	struct ipa_qmi *ipa_qmi =3D &ipa->qmi;
> +	struct ipa_fltr_installed_notif_req notif =3D { };
> +	struct qmi_response_type_v01 rsp;
> +	struct qmi_txn txn;
> +	u32 count;
> +	u32 i;
> +	int ret;

[ ... ]

> +	ret =3D qmi_send_request(&ipa_qmi->client_handle, &ipa_qmi->modem_sq,
> +			       &txn, IPA_QMI_FILTER_INSTALLED_NOTIF,
> +			       sizeof(notif),
> +			       ipa_fltr_installed_notif_req_ei, &notif);
> +	if (ret) {
> +		qmi_txn_cancel(&txn);
> +		dev_warn(ipa->dev, "error %d sending filter notification\n",
> +			 ret);
> +		return;
> +	}
> +	/* On success qmi_txn_wait() returns the number of decoded bytes */
> +	ret =3D qmi_txn_wait(&txn, msecs_to_jiffies(1000));
> +	if (ret < 0)
> +		dev_warn(ipa->dev, "filter notification not acknowledged: %d\n",
> +			 ret);
> +}

[Severity: Medium]
Are the buffer lengths passed to qmi_send_request() here and to
qmi_send_response() in ipa_server_install_filter_rule() too small when all
IPA_QMI_MAX_FILTERS (64) entries are used?

qmi_encode() accounts for 3 bytes of TLV type/length overhead per top-level
TLV, so encoding 64 entries needs 528 bytes for
ipa_fltr_installed_notif_req and 523 bytes for ipa_install_fltr_rule_rsp,
while both C structs are only 520 bytes.  When the modem sends 64 filter
specs, qmi_encode() fails with -ETOOSMALL, aborting the response before
sending the notification or installing WAN downlink filters.

[Severity: Low]
Does ipa_server_filter_notif() leave rsp uninitialized and ignore remote
QMI rejections?

qmi_txn_wait() returns the decoded byte count (>=3D 0) without inspecting
rsp.result, so unlike ipa_qmi_install_wan_filters(), a
QMI_RESULT_FAILURE_V01 reply from the modem is silently ignored.

[ ... ]

> +	ret =3D qmi_send_request(&ipa_qmi->client_handle, &ipa_qmi->modem_sq,
> +			       &txn, IPA_QMI_INSTALL_FILTER_RULE,
> +			       IPA_QMI_INSTALL_FILTER_RULE_REQ_SZ,
> +			       ipa_install_fltr_rule_req_ei, req);

[Severity: Medium]
Can concurrent reads and writes of ipa_qmi->modem_sq produce a torn
sockaddr_qrtr inside qrtr_sendmsg() and qrtr_node_enqueue()?

qmi_send_message() forwards the caller's live sq pointer directly into
msghdr.msg_name without copying it.  ipa_server_bye() zeroes
ipa_qmi->modem_sq on server_handle.wq and ipa_client_new_server() writes
sq_family before sq_node and sq_port on client_handle.wq, with no lock
serializing against ipa_open() or ipa_server_filter_notif().

CPU0 (ipa_open / server_handle.wq)  CPU1 (server_handle.wq / client_handle.=
wq)
qmi_send_request(..., &modem_sq)
  qrtr_sendmsg()
    addr->sq_family =3D=3D AF_QIPCRTR
                                    ipa_server_bye()
                                      memset(&ipa_qmi->modem_sq, 0, ...)
    qrtr_node_enqueue()
      to->sq_node / to->sq_port     <-- sends to node 0 / port 0

A torn address misdirects the QMI request and leaves the WAN downlink
filters uninstalled, while qmi_txn_wait() stalls for the full 1000 ms
timeout.  Protecting modem_sq with a lock and passing a local copy to
qmi_send_request() prevents torn reads.

[ ... ]

> +static void ipa_server_install_filter_rule(struct qmi_handle *qmi,
> +					   struct sockaddr_qrtr *sq,
> +					   struct qmi_txn *txn,
> +					   const void *decoded)
> +{
> +	struct ipa_qmi *ipa_qmi =3D container_of(qmi, struct ipa_qmi, server_ha=
ndle);
> +	struct ipa *ipa =3D container_of(ipa_qmi, struct ipa, qmi);
> +	const struct ipa_install_fltr_rule_req *req =3D decoded;
> +	struct ipa_install_fltr_rule_rsp rsp =3D { };
> +	u32 count;
> +	u32 i;
> +	int ret;
> +
> +	if (ipa->version > IPA_VERSION_2_6L)
> +		return;
> +
> +	dev_dbg(ipa->dev,
> +		"received install filter rule request (%u specs)\n",
> +		req->filter_spec_list_valid ? req->filter_spec_list_len : 0);
> +
> +	ret =3D ipa_table_install_filter_rules(ipa, req);
> +	if (ret)
> +		dev_err(ipa->dev, "error %d installing filter rules\n", ret);
> +
> +	rsp.rsp.result =3D QMI_RESULT_SUCCESS_V01;
> +	rsp.rsp.error =3D QMI_ERR_NONE_V01;

[Severity: High]
Can an unprivileged local user in init_net overwrite the live IPA hardware
filter tables via AF_QIPCRTR?

qrtr_create() and qrtr_sendmsg() -> qrtr_local_enqueue() require no
capabilities for local sockets in init_net.
ipa_server_install_filter_rule() never verifies that sq->sq_node matches
the modem (or rejects local-node senders), so any local user can program
arbitrary filter rules into IPA SRAM and trigger unsolicited QMI requests
to the modem.

[Severity: High]
Does calling ipa_table_install_filter_rules() from server_handle.wq race
with ipa_modem_crashed() on the lockless command channel?

ipa_channel_trans_alloc() and ipa_trans_pool_alloc() update
trans_info->free_id and sg_pool/cmd_pool without any lock because
ipa_modem_crashed() was previously the only runtime producer on
IPA_ENDPOINT_AP_COMMAND_TX after ipa_setup().

CPU0 (server_handle.wq)             CPU1 (SSR notifier)
ipa_server_install_filter_rule()    ipa_modem_crashed()
  ipa_table_install_filter_rules()    ipa_table_reset(ipa, true)
    ipa_cmd_trans_alloc()               ipa_cmd_trans_alloc()
      trans_info->free_id                 trans_info->free_id
      memset(trans, 0, ...)               memset(trans, 0, ...) <-- aliases=
 slot

Concurrent command submission aliases active struct ipa_trans slots and
corrupts DMA descriptors and IPA SRAM tables.  Serializing command-channel
callers or ipa_table_install_filter_rules() against ipa_modem_crashed()
with a mutex prevents the corruption.

[Severity: Medium]
Should ipa_server_install_filter_rule() report a QMI error and skip the
installed notification when ipa_table_install_filter_rules() fails?

Right now a non-zero return is only logged, while rsp.rsp.result is still
set to QMI_RESULT_SUCCESS_V01 with fabricated handles and
ipa_server_filter_notif() still reports QMI_RESULT_SUCCESS_V01, leaving the
modem and AP IPA filter tables out of sync.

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
> +
> +	/* The modem also needs the AP's WAN downlink filters before it can
> +	 * forward downlink traffic into the AP's IPA.  Stock ipacm sends
> +	 * this request after setting up its local rules; do the same here.
> +	 * On IPA v2.6L the modem owns the WAN DL filters; an AP-side
> +	 * request conflicts with it and leaves DL at 0 pps.
> +	 */
> +	if (ipa->version !=3D IPA_VERSION_2_6L)
> +		ipa_qmi_install_wan_filters(ipa);
> +}

[Severity: High]
Can ipa_qmi_teardown() cause a use-after-free of ipa_qmi->client_handle
while ipa_server_install_filter_rule() is running on server_handle.wq?

Previously no server_handle callback touched client_handle.
ipa_qmi_teardown() releases and zeroes client_handle before draining
server_handle.wq:

drivers/net/ipa/ipa_qmi.c:ipa_qmi_teardown() {
	qmi_handle_release(&ipa->qmi.client_handle);
	memset(&ipa->qmi.client_handle, 0, sizeof(ipa->qmi.client_handle));

	qmi_handle_release(&ipa->qmi.server_handle);
	memset(&ipa->qmi.server_handle, 0, sizeof(ipa->qmi.server_handle));
}

CPU0 (ipa_remove / ipa_shutdown)    CPU1 (server_handle.wq)
                                    ipa_server_install_filter_rule()
                                      ipa_server_filter_notif()
                                        qmi_txn_wait(&txn, ...)
ipa_qmi_teardown()
  qmi_handle_release(&client_handle)
  memset(&client_handle, 0, ...)
                                      ipa_qmi_install_wan_filters()
                                        qmi_txn_init(&client_handle, ...)
                                          mutex_lock(&txn_lock) <-- UAF
  qmi_handle_release(&server_handle)

Releasing server_handle before releasing and zeroing client_handle in
ipa_qmi_teardown() closes this window.

[Severity: Medium]
Can running up to two blocking 1000 ms qmi_txn_wait() calls inside
ipa_server_install_filter_rule() stall all other server_handle messages?

qmi_handle_init() creates server_handle.wq with alloc_ordered_workqueue(),
so sleeping in ipa_server_filter_notif() and ipa_qmi_install_wan_filters()
head-of-line blocks incoming IPA_QMI_FILTER_INSTALLED_NOTIF,
IPA_QMI_CONFIG, INDICATION_REGISTER, and QRTR BYE/ENETRESET packets for up
to 2 seconds and widens the teardown race on client_handle.  Deferring the
outbound client_handle transactions to a separate work item cancelled
before releasing client_handle avoids blocking server_handle.wq.

[ ... ]

> @@ -484,7 +831,7 @@ int ipa_qmi_setup(struct ipa *ipa)
>  	 * sent over the server handle if requested.
>  	 */
>  	ret =3D qmi_handle_init(&ipa_qmi->server_handle,
> -			      max_recv, &ipa_server_ops,
> +			      max_recv, &ipa_server_ops,
>  			      ipa_server_msg_handlers);
>  	if (ret)
>  		return ret;
> @@ -494,11 +841,11 @@ int ipa_qmi_setup(struct ipa *ipa)
>  	if (ret)
>  		goto err_server_handle_release;
> =20
> -	/* The client handle is only used for sending an INIT_DRIVER request
> -	 * to the modem, and receiving its response message.
> +	/* The client handle sends INIT_DRIVER and filter-rule requests to
> +	 * the modem, and receives their response messages.
>  	 */
>  	ret =3D qmi_handle_init(&ipa_qmi->client_handle,
> -			      IPA_QMI_CLIENT_MAX_RCV_SZ, &ipa_client_ops,
> +			      max_client_recv, &ipa_client_ops,
>  			      ipa_client_msg_handlers);

[Severity: Medium]
Does ipa_qmi_setup() expose server_handle to incoming
IPA_QMI_INSTALL_FILTER_RULE requests before client_handle is initialized?

qmi_add_server() publishes server_handle before qmi_handle_init() sets up
client_handle, so an early request can lock uninitialized mutexes and touch
an uninitialized txns IDR in client_handle.  On error from
qmi_add_lookup(), err_client_handle_release also releases and zeroes
client_handle before draining server_handle.  Initializing client_handle
before qmi_add_server() and unwinding server_handle first fixes both paths.

> diff --git a/drivers/net/ipa/ipa_qmi_msg.h b/drivers/net/ipa/ipa_qmi_msg.h
> index 1924ac2dfa905..074ef049dc9c7 100644
> --- a/drivers/net/ipa/ipa_qmi_msg.h
> +++ b/drivers/net/ipa/ipa_qmi_msg.h

[ ... ]

> +struct ipa_install_fltr_rule_req {
> +	u8 filter_spec_list_valid;
> +	u8 filter_spec_list_len;
> +	struct ipa_filter_spec filter_spec_list[IPA_QMI_MAX_FILTERS];
> +};
> +
> +struct ipa_filter_handle {
> +	u32 filter_spec_identifier;
> +	u32 filter_handle;
> +};
> +
> +/* The response maps every spec identifier back to a rule handle */
> +struct ipa_install_fltr_rule_rsp {
> +	struct qmi_response_type_v01 rsp;
> +	u8 filter_handle_list_valid;
> +	u8 filter_handle_list_len;
> +	struct ipa_filter_handle filter_handle_list[IPA_QMI_MAX_FILTERS];
> +};
> +
> +/* FILTER_INSTALLED_NOTIF is sent by the AP after installing the rules */
> +struct ipa_filter_handle_index {
> +	u32 filter_handle;
> +	u32 filter_index;
> +};
> +
> +struct ipa_fltr_installed_notif_req {
> +	u32 source_pipe_index;
> +	u16 install_status;
> +	u8 filter_index_list_len;
> +	struct ipa_filter_handle_index filter_index_list[IPA_QMI_MAX_FILTERS];
> +};

[Severity: High]
Must filter_spec_list_len, filter_handle_list_len, and
filter_index_list_len be u32 instead of u8?

For QMI_DATA_LEN elements, qmi_encode() unconditionally reads sizeof(u32)
bytes from the struct field and qmi_decode() unconditionally writes
sizeof(u32) bytes to it, while elem_size only selects a 1-byte or 2-byte
wire length.  With u8 fields, those 4-byte accesses overlap struct padding
and element [0] of the following array: in ipa_server_filter_notif(),
filter_index_list[0].filter_handle (1) is read into the upper bytes of the
length so qmi_encode() fails unconditionally with -EINVAL, and decoding
corrupts element [0].  All three fields need to be u32 while setting
.elem_size =3D sizeof(u8) explicitly in drivers/net/ipa/ipa_qmi_msg.c.

> diff --git a/drivers/net/ipa/ipa_table.c b/drivers/net/ipa/ipa_table.c
> index b2d17202f2139..8fa6e5c0f78b5 100644
> --- a/drivers/net/ipa/ipa_table.c
> +++ b/drivers/net/ipa/ipa_table.c

[ ... ]

> @@ -481,6 +482,15 @@ static void ipa_table_init_add(struct ipa_trans *tra=
ns, bool filter, bool ipv6)
>  int ipa_table_setup(struct ipa *ipa)
>  {
>  	struct ipa_trans *trans;
> +	int ret;
> +
> +	/* Make sure the modem's TX pipe has a rule that delivers downlink
> +	 * traffic to the AP before the tables are programmed, rather than
> +	 * waiting for a QMI INSTALL_FILTER_RULE request from the modem.
> +	 */
> +	ret =3D ipa_v2_dl_setup(ipa);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does modem SSR wipe the IPA v2.x default downlink filter and modem-range
route table entries without ever restoring them?

On QCOM_SSR_BEFORE_SHUTDOWN, ipa_modem_crashed() calls
ipa_table_reset(ipa, true).  ipa_route_reset() overwrites modem route
entries 0..modem_route_count - 1 with the zero rule instead of
ap_route_rule_addr, and ipa_filter_reset_table() overwrites the
IPA_ENDPOINT_MODEM_LAN_TX downlink filter slot with the zero rule.
Because ipa->setup_complete remains true across SSR, neither
ipa_v2_dl_setup() nor ipa_ap_route_setup() runs again when the modem
restarts, leaving hashed modem routes broken and downlink packets dropped
unless the modem sends a new QMI filter request.

[ ... ]

> @@ -1009,7 +1033,6 @@ static u32 ipa_filter_slot(struct ipa *ipa, u32 end=
point_id)
> =20
>  static int ipa_hdr_proc_ctx_setup(struct ipa *ipa, struct ipa_trans *tra=
ns)
>  {
> -	u8 *hdr;
>  	u32 *ctx;

[Severity: Medium]
Does ipa_hdr_proc_ctx_setup() write an unimplemented PROC_CTX register on
IPA v2.6L/v2.0 and store host-endian words in DMA memory?

ipa_mem_setup() explicitly skips PROC_CTX programming for IPA versions
<=3D IPA_VERSION_2_6L other than IPA_VERSION_2_5 because those versions have
no PROC_CTX block, yet ipa_table_install_filter_rules() now calls
ipa_hdr_proc_ctx_setup() for all versions <=3D IPA_VERSION_2_6L and issues
IPA_CMD_REGISTER_WRITE to IPA_SYS_PKT_PROC_CNTXT_BASE (0x5d8), even though
the WAN route rule no longer uses a processing context.  In addition,
ctx[0] and ctx[1] are written to coherent DMA memory as host-endian u32
values instead of __le32 with cpu_to_le32().

[ ... ]

> +	if (!ipa->dl_flt_rule_virt) {
> +		rule =3D dma_alloc_coherent(ipa->dev, IPA_V2_FLT_RULE_MAX_SIZE,
> +					  &ipa->dl_flt_rule_addr, GFP_KERNEL);
> +		if (!rule)
> +			return -ENOMEM;
> +		ipa->dl_flt_rule_size =3D IPA_V2_FLT_RULE_MAX_SIZE;
> +		memset(rule, 0, ipa->dl_flt_rule_size);
> +		ipa->dl_flt_rule_virt =3D rule;
> +		rule =3D ipa_flt_rule_write_match_all(rule, IPA_V2_WAN_RT);
> +		put_unaligned_le32(0, rule);
> +	}

[Severity: High]
Can ipa_table_install_filter_rules() free the live ipa->dl_flt_rule_virt
DMA buffer while IPA hardware filter tables still point to it?

ipa_v2_dl_setup() now allocates ipa->dl_flt_rule_virt and programs its DMA
address into hardware before ipa_table_install_filter_rules() is called.
In ipa_table_install_filter_rules(), dl_old_virt starts as NULL and is not
assigned from ipa->dl_flt_rule_virt until after the uplink
modem_flt_rule_virt[i] allocation loop.  If dma_alloc_coherent() fails for
modem_flt_rule_virt[i], err_free sees ipa->dl_flt_rule_virt !=3D dl_old_virt
and frees the live downlink buffer without updating the hardware tables,
causing a DMA use-after-free.  Saving dl_old_virt/addr/size before the
uplink allocation loop avoids this.

[ ... ]

> @@ -1134,7 +1226,13 @@ int ipa_table_install_filter_rules(struct ipa *ipa,
> =20
>  		spec =3D &req->filter_spec_list[i];
> =20
> -		if (any_mux && (!spec->is_mux_id_valid || spec->mux_id !=3D 1))
> +		/* ModemManager's bearer mux is 0 (qmapmux0.0), but the
> +		 * modem's uplink filter specs have also been seen with the
> +		 * on-wire mux 1.  Accept either rather than dropping the
> +		 * uplink rule set entirely.
> +		 */
> +		if (any_mux && (!spec->is_mux_id_valid ||
> +				(spec->mux_id !=3D 0 && spec->mux_id !=3D 1)))
>  			continue;

[Severity: Medium]
Does ipa_table_install_filter_rules() return a non-negative value instead
of -ENOMEM when dma_alloc_coherent() fails?

ret is set by pm_runtime_get_sync() (0 or 1 on success), and the error
branches for modem_flt_rule_virt[i] and dl_flt_rule_virt jump directly to
err_free without assigning ret =3D -ENOMEM, misreporting allocation failure
to ipa_server_install_filter_rule().

[ ... ]

> @@ -1207,7 +1305,11 @@ int ipa_table_install_filter_rules(struct ipa *ipa,
>  		if (!pipe5_base)
>  			goto err_free;
>  		memset(pipe5_base, 0, IPA_V2_ROUTE_RULE_SIZE);
> -		ptr =3D ipa_rt_rule_write_match_all(pipe5_base, 5, true);
> +		/* Stock uses a plain header-table entry for the WAN route
> +		 * (proc_ctx =3D 0, hdr_offset into the system header table),
> +		 * not a header processing context; follow it.
> +		 */
> +		ptr =3D ipa_rt_rule_write_match_all(pipe5_base, 5, false);
>  		put_unaligned_le32(0, ptr);
>  		ipa->pipe_5_route_rule_virt =3D pipe5_base;
>  		ipa->pipe_5_route_rule_addr =3D pipe5_addr;

[Severity: Medium]
Does the pipe5_base allocation failure branch also drop -ENOMEM and return
the stale pm_runtime_get_sync() return value from err_free?

Setting ret =3D -ENOMEM before jumping to err_free on all three
dma_alloc_coherent() failure paths ensures callers receive a negative
errno.

[Severity: Medium]
Does ipa_table_install_filter_rules() leak old_virt[0..1] and dl_old_virt
when the route-table ipa_cmd_trans_alloc() returns NULL?

After ipa_trans_commit_wait() commits the new filter table addresses,
failing ipa_cmd_trans_alloc(ipa, 2 * n) in the route-table update loop
jumps directly to out_power_put, bypassing the dma_free_coherent() calls
for the superseded coherent DMA buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D11
