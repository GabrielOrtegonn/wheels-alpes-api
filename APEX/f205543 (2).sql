prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>1920223102872561515
,p_default_application_id=>205543
,p_default_id_offset=>0
,p_default_owner=>'WKSP_SAAVEDRA'
);
end;
/
 
prompt APPLICATION 205543 - Wheels Alpes
--
-- Application Export:
--   Application:     205543
--   Name:            Wheels Alpes
--   Date and Time:   03:56 Wednesday December 2, 2026
--   Exported By:     G,ORTEGON@UNIANDES.EDU.CO
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     29
--       Items:                   83
--       Computations:             1
--       Validations:              4
--       Processes:               28
--       Regions:                 73
--       Buttons:                 32
--       Dynamic Actions:          4
--     Shared Components:
--       Logic:
--         Build Options:          1
--       Navigation:
--         Lists:                  2
--         Breadcrumbs:            1
--           Entries:             26
--       Security:
--         Authentication:         2
--         Authorization:          3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   4
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_SAAVEDRA')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Wheels Alpes')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'WHEELS-ALPES')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'9676749843FC3D9A4F3D725327D7D8C5C48875CF0AEFF293A60DD68B7FD71FB0'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(10330321111613382449)
,p_application_tab_set=>0
,p_logo_type=>'T'
,p_logo_text=>'Wheels Alpes'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Wheels Alpes'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461347163918
,p_version_scn=>'15864821937727'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(10328420273717988322)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(10328421007487988328)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328414900050988311)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328415255546988312)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328415515308988313)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328415810609988314)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328416194398988314)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328416404600988315)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328416731559988315)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328417054133988316)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328417343689988316)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328417694282988317)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328417991215988317)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328418283166988318)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328418525788988318)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10328418804897988319)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(10328421007487988328)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10328434161205988396)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10328434755851988397)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(10328434161205988396)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10328435262609988399)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(10328434161205988396)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(10328420273717988322)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:Wg17FPkEsoHOc3by_S4AUmtS_6Ny7jGpxWOku1TJn6Y'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010717Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10407799967602122543)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'4'
,p_created_on=>wwv_flow_imp.dz('20261102213107Z')
,p_updated_on=>wwv_flow_imp.dz('20261102213107Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19498946529518379177)
,p_list_item_display_sequence=>220
,p_list_item_link_text=>'Calificar pasajero'
,p_static_id=>'calificar-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:50:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'50'
,p_created_on=>wwv_flow_imp.dz('20261201200158Z')
,p_updated_on=>wwv_flow_imp.dz('20261201200158Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18918965452411981354)
,p_list_item_display_sequence=>170
,p_list_item_link_text=>unistr('Crear rese\00F1a de conductor')
,p_static_id=>unistr('crear-rese\00F1a-de-conductor')
,p_list_item_link_target=>'f?p=&APP_ID.:40:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'40'
,p_created_on=>wwv_flow_imp.dz('20261130213316Z')
,p_updated_on=>wwv_flow_imp.dz('20261130213316Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19553230556423749632)
,p_list_item_display_sequence=>240
,p_list_item_link_text=>'E3 - Comparativo por universidad'
,p_static_id=>'e3-comparativo-por-universidad'
,p_list_item_link_target=>'f?p=&APP_ID.:52:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'52'
,p_created_on=>wwv_flow_imp.dz('20261202004119Z')
,p_updated_on=>wwv_flow_imp.dz('20261202004119Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19554280439739118108)
,p_list_item_display_sequence=>250
,p_list_item_link_text=>unistr('E3 - Tablero de reputaci\00F3n (conductor)')
,p_static_id=>unistr('e3-tablero-de-reputaci\00F3n-conductor')
,p_list_item_link_target=>'f?p=&APP_ID.:53:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'53'
,p_created_on=>wwv_flow_imp.dz('20261202005147Z')
,p_updated_on=>wwv_flow_imp.dz('20261202005147Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19556202680578211094)
,p_list_item_display_sequence=>260
,p_list_item_link_text=>unistr('E3 - Tablero de reputaci\00F3n (pasajero)')
,p_static_id=>unistr('e3-tablero-de-reputaci\00F3n-pasajero')
,p_list_item_link_target=>'f?p=&APP_ID.:54:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'54'
,p_created_on=>wwv_flow_imp.dz('20261202010717Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010717Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10384028590322004869)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Estado del viaje'
,p_static_id=>'estado-del-viaje'
,p_list_item_link_target=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(10340962944052142878)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'13'
,p_created_on=>wwv_flow_imp.dz('20261102192844Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221242Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10376780362118238335)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Gestionar solicitudes'
,p_static_id=>'gestionar-solicitudes'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(10340962944052142878)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'12'
,p_created_on=>wwv_flow_imp.dz('20261102190345Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221211Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10391285162198573032)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Historial de viajes'
,p_static_id=>'historial-de-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_security_scheme=>wwv_flow_imp.id(10340962944052142878)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'14'
,p_created_on=>wwv_flow_imp.dz('20261102195932Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221258Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10328431542204988385)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10402750548700894191)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Mi perfil'
,p_static_id=>'mi-perfil'
,p_list_item_link_target=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(10341088635717153334)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20'
,p_created_on=>wwv_flow_imp.dz('20261102205304Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221327Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19220525505057770353)
,p_list_item_display_sequence=>190
,p_list_item_link_text=>unistr('Mis rese\00F1as')
,p_static_id=>unistr('mis-rese\00F1as')
,p_list_item_link_target=>'f?p=&APP_ID.:42:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'42'
,p_created_on=>wwv_flow_imp.dz('20261130234446Z')
,p_updated_on=>wwv_flow_imp.dz('20261130234446Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10411598846326290502)
,p_list_item_display_sequence=>120
,p_list_item_link_text=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_list_item_link_target=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(10341088635717153334)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'22'
,p_created_on=>wwv_flow_imp.dz('20261102215907Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221418Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10362410324981963983)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(10340962944052142878)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'11'
,p_created_on=>wwv_flow_imp.dz('20261102181802Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221157Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10351759388569706675)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>unistr('Registrar veh\00EDculo')
,p_static_id=>unistr('registrar-veh\00EDculo')
,p_list_item_link_target=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-forms'
,p_security_scheme=>wwv_flow_imp.id(10340962944052142878)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'10'
,p_created_on=>wwv_flow_imp.dz('20261102173509Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221137Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10391580491543593251)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Registro conductor'
,p_static_id=>'registro-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-forms'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2'
,p_created_on=>wwv_flow_imp.dz('20261102200254Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221701Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19112975209385531781)
,p_list_item_display_sequence=>180
,p_list_item_link_text=>unistr('Rese\00F1as p\00FAblicas de conductores')
,p_static_id=>unistr('rese\00F1as-p\00FAblicas-de-conductores')
,p_list_item_link_target=>'f?p=&APP_ID.:41:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'41'
,p_created_on=>wwv_flow_imp.dz('20261130230500Z')
,p_updated_on=>wwv_flow_imp.dz('20261130230500Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19507291301011669311)
,p_list_item_display_sequence=>230
,p_list_item_link_text=>unistr('Rese\00F1as recibidas')
,p_static_id=>unistr('rese\00F1as-recibidas')
,p_list_item_link_target=>'f?p=&APP_ID.:51:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'51'
,p_created_on=>wwv_flow_imp.dz('20261201205019Z')
,p_updated_on=>wwv_flow_imp.dz('20261201205019Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10427968213426012394)
,p_list_item_display_sequence=>140
,p_list_item_link_text=>'RFC1 - Solicitudes por localidad'
,p_static_id=>'rfc1-solicitudes-por-localidad'
,p_list_item_link_target=>'f?p=&APP_ID.:32:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-area-chart'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'32'
,p_created_on=>wwv_flow_imp.dz('20261102235926Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235926Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19215673840976150223)
,p_list_item_display_sequence=>200
,p_list_item_link_text=>'RFC1 - Top 10 conductores'
,p_static_id=>'rfc1-top-10-conductores'
,p_list_item_link_target=>'f?p=&APP_ID.:45:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'45'
,p_created_on=>wwv_flow_imp.dz('20261130235709Z')
,p_updated_on=>wwv_flow_imp.dz('20261130235709Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19222253644433186147)
,p_list_item_display_sequence=>210
,p_list_item_link_text=>unistr('RFC2 - Evoluci\00F3n de reputaci\00F3n')
,p_static_id=>unistr('rfc2-evoluci\00F3n-de-reputaci\00F3n')
,p_list_item_link_target=>'f?p=&APP_ID.:46:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'46'
,p_created_on=>wwv_flow_imp.dz('20261201000308Z')
,p_updated_on=>wwv_flow_imp.dz('20261201000308Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10457623606908944204)
,p_list_item_display_sequence=>150
,p_list_item_link_text=>'RFC2 - Ingresos por localidad'
,p_static_id=>'rfc2-ingresos-por-localidad'
,p_list_item_link_target=>'f?p=&APP_ID.:33:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-area-chart'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'33'
,p_created_on=>wwv_flow_imp.dz('20261103023444Z')
,p_updated_on=>wwv_flow_imp.dz('20261103023444Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10461189061320678469)
,p_list_item_display_sequence=>160
,p_list_item_link_text=>'RFC3 - Viajes por conductor'
,p_static_id=>'rfc3-viajes-por-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:34:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-area-chart'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'34'
,p_created_on=>wwv_flow_imp.dz('20261103025420Z')
,p_updated_on=>wwv_flow_imp.dz('20261103025420Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10410522207736211917)
,p_list_item_display_sequence=>110
,p_list_item_link_text=>'Solicitar cupo'
,p_static_id=>'solicitar-cupo'
,p_list_item_link_target=>'f?p=&APP_ID.:21:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(10341088635717153334)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'21'
,p_created_on=>wwv_flow_imp.dz('20261102214601Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221359Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10395915386209706925)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Tablero del conductor - RFA1'
,p_static_id=>'tablero-del-conductor-rfa1'
,p_list_item_link_target=>'f?p=&APP_ID.:30:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-dashboard'
,p_security_scheme=>wwv_flow_imp.id(10340962944052142878)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'30'
,p_created_on=>wwv_flow_imp.dz('20261102202151Z')
,p_updated_on=>wwv_flow_imp.dz('20261102221552Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10429035769787453246)
,p_list_item_display_sequence=>130
,p_list_item_link_text=>'Tablero del pasajero - RFA2'
,p_static_id=>'tablero-del-pasajero-rfa2'
,p_list_item_link_target=>'f?p=&APP_ID.:31:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-dashboard'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'31'
,p_created_on=>wwv_flow_imp.dz('20261102233007Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233007Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800000AFA494441547801EC9DDFAB5C5715C7F7CCD5FA83B4D05C6F5A4AC16034FE085A7FA01449E2AD3E098A7F82883E8A88EFE54EE8BB0F22F85211F1C9C7FA03F141';
wwv_flow_imp.g_varchar2_table(2) := '1BD320C5225AA45AAB9154045BAF69C146A3D17BC7F99CC94ACF3D3DE7CC99B3D73967CE5EAB64DDBDCFFEB9F6777DB2F79EDC99E934F87FAE4084020E508478DE350407C8298852C0018A92CF3B3B40CE4094020E50947CDED9017206A214680D50D4AC';
wwv_flow_imp.g_varchar2_table(3) := 'DE3919051CA0644239CC421CA061744F6656072899500EB310076818DD9399D5014A2694C32CC4011A46F76466ED1FA015D2FD6376F674DE5E7AE4ECA7AC5B5E8F15F2F55E3D3840FBB3B3BBFBB3F3B3972E9C7BFCDA85F3F3FF4EA6BFCFDBFC70FA7DEB';
wwv_flow_imp.g_varchar2_table(4) := '96D7038DD06B6967777B27A630E12000018D00339D4C1F9F4EC2DE3C4C0617A3A0CDC63EA2D7D2A6D95FBA254CE7674338DC2B40020ED038307AE15EC214F66477D21B79F548BD00C4DF1016E7E0AC0E486C0B60426B348F1DAB49FFCE0162212CAA8933';
wwv_flow_imp.g_varchar2_table(5) := 'DE464F0134477BBD11CB47EA0CA0578FABB0573EB59776AD001071D724165DCDD5094038AC7F5C752541DAE372D72416C4A48B95AA0384A338DC85B33E667B058809B1693F42794F7580B626133FB2CAB51EBCB48BD8A802C4A58D2D7370A5DC81520588';
wwv_flow_imp.g_varchar2_table(6) := '0D312AAD6C59A806108E71696BE98777EB49016244ACB4A6530308C7B49CF271BA554033562A006912DDAD743EBA28A075A1560148936859A062EA439528A075A18E06C8779F92E88CA06879A18EFF6D7E344023D0CA5DAC504063178A06C88FAF8AE88C';
wwv_flow_imp.g_varchar2_table(7) := 'A0985D28D6CD2880B42E62B18BF0FEED15888D611440214CFD4D60ED63B7213DE36238DD9055B81B0329B035997F2C66EA288052BFFFC4083B96BEB1F7A0D600F14981B188E47ED62B1013CBD600D5BBE4B556147080AC44BAA375B606E87F5BE174473E';
wwv_flow_imp.g_varchar2_table(8) := 'F9B02352A03540235AA3BBBA428198CDC0015A21AE57D72BE000D5EBD3AED6502F07A826D82FBC723360354DCC573940150800CE8B0B8030F215CDCC173B402508000CE0DCBD734FC0C85356D2D47C910354400050000670DEFE91DD8091A78CBA4273F3';
wwv_flow_imp.g_varchar2_table(9) := '8F0E500E0100011480011CA9224F1975B491724F83FFDF7A0402C000109E0186346FF7BDE34CF6481BDA660FFEC301820180000CF2673EFA7192D7D89BEFDE095247DBEB370F82FE7FE31BD18FB045CC00629184B7BEEBBD0150C897197502D195BFDF28';
wwv_flow_imp.g_varchar2_table(10) := '6B62AECC3C40EC3E441D784E9C7A0FD95A0322DAD248FA92B76AA6010200D97D9AC02390D0562ED5D68F32D300FDF3D63D46761401A4499ABF5437699F6A1BB300B1FB5CFFCF4176EF61475937C07294310663ADDB3F95F6660192A3EBD8F19DF0AF97F7';
wwv_flow_imp.g_varchar2_table(11) := '5B197DAD1F652601CAEF18CFFCFCA721C65EDE7F31DB4C04C8ECA1FF1F83CD68122009F699CF7C2168D8BDEFFE50E028B378A1360790EC3E80B3F389CF060D3BF9C9CF0DB6030C3DB13980E49517E06889FFC6930F6443C9CE963D18F9610A208E188E1A';
wwv_flow_imp.g_varchar2_table(12) := '761FEDF85A3DC66C01B478D9DE149C7F5F7D3A3CFB8D2F67B6FF936FAFEC26C798B55DC8144012DCBAE34BC079F2AB5F0C2FFCEE97993DF3D8A3E1E297CE05EAAA489263ACAA3ED5723300E52FCF75C1BCFAA36F65D0BCEDC3BBE1C1CF3F9C1979FA5047';
wwv_flow_imp.g_varchar2_table(13) := '5A65633CC6AAD6D2B4DC0C404D04618761D7019813EF3B77BB0BF9EDFB4F6660D1E676452123C718F7AC4255B28FE600BAF3D4FB2B83F9CA955F57D6DDFFC1E5B7A0D4B591CEF24A4F9E534ECD002441ADBBABD4C2F5D7E757725037F6CACE236D6006A0';
wwv_flow_imp.g_varchar2_table(14) := '758E953F3D75F148386FECFF394859DD05FC4827230F6600229E5C7249AB8C1D44FE8DE8C96F3E12FEF0E3EF64F6F4F7962FE3A5AEAA3FE5CC717D8D7F2EA0CF98CD14404D02C50E23A05CFBCBD580D1EFC1AF7C3DFBB50779B75715300110FF02CD92B7';
wwv_flow_imp.g_varchar2_table(15) := '4F7F8064A501D1EED79E0818E090B23BADECB8682073C89C8BA234FFDC5A950D80228E94A6E0DCD2D35C6202A0636FD8EA3DB056EE412600EA9D9EC5844340BB98B6F73FA600BAF6DCAF7A1738F5094D01D44730AD416A0220F92D7C1F00C91C43CC2973';
wwv_flow_imp.g_varchar2_table(16) := 'F799260FD0956B37B2F72B232ABF28256D6AFCE2B4C97B81F2E3C91C5CA2993B5F97627E7D8046A4020124907CF406C375A0206D62BC2788F70235699B6FC30715998FB9F1215F975A3E5980081C0124907C5D8B7C92B4CB00E6772BE6646E7CC0972EE7';
wwv_flow_imp.g_varchar2_table(17) := '1D72EC24012260048E0012C8BCC0ABDE14966FDB362F9F74656E7CC0177C6A3BDE26F74B0E20DE7948C0081C0114F1F928326572479172CDB4ECB8C307E6C5277CD39C6F13C64A0AA0EB370F82BCFA21705502AF730FAA1AA3582EC717F79F621DBE0011';
wwv_flow_imp.g_varchar2_table(18) := 'BEE163B17ECCCF490144800846591029977B5097C7189F9767AEA2C9DCE263B17EACCF4901C431C1DF74B9831483C231562CD37A96E3AB6A0ECAF10D1FB5E6DC84717A04A8DBE5CAD170D7F689DA89D89DB807691E6375C757DE19F14D7CCDD78D359F0E';
wwv_flow_imp.g_varchar2_table(19) := '400DDFB221BB93E63126BB8F8C5D05831C6F29ED42C90024419320C97359AAB90B35DD7DCAFC48A12C39809A0445760A8D5DA8E9EED3C4AF31B631091081D2D885ACEF3EE8681620D985F87D57DB0BB5F5DDC734402C9E97D5A46D8E32BEB983BE320679';
wwv_flow_imp.g_varchar2_table(20) := '8B36861DA893B8FCF11717837CBF212FEBE5386A32196DE9435BC6602CF216CD1C407C232B0127F0BC6FF981FB8E6571E7386A7294010F6DE944DF7BEEBC23039131199B724B660A2002CC37B2020F813FB5FDA62CD6A7DEB24CB90F6505153F004CE0A1';
wwv_flow_imp.g_varchar2_table(21) := '3FCDEE5D00449E31199B3928B7626600FADB95DF665FE74B60093881278F1DBB632B50469E2F926297C178C6C873E711C0689BEF4F9E32DA02117391B760260022A0CF3FFB9B2C9EEC36043C7BC8FDA0EC36048F3D1A64A7A10979B9F3D086B694E78D32';
wwv_flow_imp.g_varchar2_table(22) := 'EA28632EE6249FBA250F108124A0041278D86DC897191070AFA11D266DC863D4D146CA8B2975B4A39C39999B7CCA962C40DC45B8D81248B92CD7C1930F32ED3029238FC9735D4A3B40634EE6C68794414A0E20EE204FFDF0BBD97D878B2D8194CB725DE0';
wwv_flow_imp.g_varchar2_table(23) := 'B5EB9893230D1F00497CD29E67E8F1920108508AC6714220DB8A0C0058DBFE1C69F4C78ABEB51D73D3FAA503D0E29514B0E48DE324467000C034C6D0F42BC61FEDBEC900A42D8C8FD74C0107A8994EDEAA4281D600BDEE203C5731A6171B52A035408634';
wwv_flow_imp.g_varchar2_table(24) := '4A7EA9319B8103548687973556C0016A2C95372C53A0354077CD2EFB1DA84CD11196C5C4B23540E83409F3A35FE94EA1DBA814389C870B310E470174309FFC2C6672EF3B7E05A2000AE1D077A0D1331017C328807666971DA09103141BC32880D0CEEF41';
wwv_flow_imp.g_varchar2_table(25) := 'A82036AE34F6FEC36AA3013A98CFA32E6138E1365E05A201620BF45D689C00ECCC2ECD623D8F0608077C1742857199C6F1C58A550062176230B7F128A0B1FBB05A158018488B68C672EB5601CD58A90104D19A8E752BA1DDD18911B1D252400D201CC231';
wwv_flow_imp.g_varchar2_table(26) := 'BF50A3C4DAD64B0762438C3427530508C7FC428D0A9B695DC4461D202ED487F3C387365342BB5E111362A3AD803A403888A338CC96C9B3DB700A100362414CBAF0A213807014878FEF3DF11097369EDDFA5700ED8901B1E86AF6CE001287B9B4B11079F6';
wwv_flow_imp.g_varchar2_table(27) := 'B41F05D01CEDBB9EAD738058000BD9DEBB3461513CBB75A3801C57688DE6DDCC7274D45E00922959148B03244CCA3D6DAF003D059CAE8F2BE62A5AAF00C9E480842D613ACCEE490E94A8B33A5D02132E703946C321C0112F0701482627E582074C1862BC';
wwv_flow_imp.g_varchar2_table(28) := '7E7EF84EB1C9F4F0D3D64DB490148D96C05C9AA11D1A0E698303545C3C9F10103BFEF0E51F5837D142D2A25E433F6F1C40430BE2F3AFA78003B49E5EDEBAA080035410C41FD753C0015A4FAF745A2BADC4015212D2EA300E90D5C82BADDB015212D2EA30';
wwv_flow_imp.g_varchar2_table(29) := '0E90D5C82BADDB015212D2EA300E90D5C82BADDB015212D2CE304757EA001DD5C39FD654C0015A53306F7E5481FF030000FFFF163DBDE0000000064944415403007E11987B5E29DD200000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10328422429195988332)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700000F1B494441547801EC9DDFAB1D5715C78714A2A9A91263921A448331521B348A28A51009F5417CD1BF408AE88B508AF8EE83F85E44045F14293EF551A1880F4AA0';
wwv_flow_imp.g_varchar2_table(2) := '20C1205A4B355823A908B64D439146630B41CF6772D7DC75F63973E6D79EB9B3677F4BF6D9BFD75EEBBBD677CF9A7393DB43B7BEF3B9FFA908835C63E050A1FF8440C6088800193B5FA6178508A028C81A0111206BF7CBF88C0920E70B01A5408A81CC11';
wwv_flow_imp.g_varchar2_table(3) := 'D01320F300C8DD7C1120F708C8DC7E1120F300C8DD7C1120C70890CD1502224005851A39222002E4E875D95C2120025450A891230222408E5E97CD1502224005851A392010DA28028488A89F1502224056EE96B1210222408888FA5921200264E56E191B';
wwv_flow_imp.g_varchar2_table(4) := '2220028488A89F15021911202BBFCAD8960888002D81D2B2652220022CD3AFB2AA250222404BA0B46C99088800CBF4ABAC6A898008D012A8A49749F95A0444805A683491030222400E5E968DB5088800B5D06822070444801CBC2C1B6B1110016AA1D1C4';
wwv_flow_imp.g_varchar2_table(5) := '121068B24104684248F38B46400458B47B655C1302224013429A5F340222C0A2DD2BE39A1010019A10D2FCA21158300116ED3719170901112012901293260222409A7E93D6911010012201293169222002A4E937691D090111201290B31223655A232002';
wwv_flow_imp.g_varchar2_table(6) := 'B4864A0B97888008B044AFCAA6D6088800ADA1D2C2252220022CD1ABB2A9350222406BA8B4300504BAEA280274452CD2FADB6FDF2DAEDFBA5316DA91C44A4C470444808E80C5584EC05F7FFD4E71FBADBB6529DB2B42C4902D19DD101001BAE13578B505';
wwv_flow_imp.g_varchar2_table(7) := '7F284824081199A62F024C8373794A5DF09793AB0F916005C2C47F44808900DF16FCE71F7DACA0781544028FC6F8ED0511607CB0FA9EF0CA9B6F1704B6DF4FE0DF7FEC4441A1EDE7580B61FC98DAE32020028C836B2595407E7545806A60D520E009FC55';
wwv_flow_imp.g_varchar2_table(8) := 'B3FC439BB1B2B3F72112EC01317225028C0C3081EC8FF8D0431F2F6F7D3F467B1B0942E2B04E252E0222405C3CD7A4F13DBF1F20F84F9E7DD80FADB521016B6C90AF49431936A73A0E0222401C1C37A490F713C0364160EF0A7E5BC71AD65A1F19C8B2BE';
wwv_flow_imp.g_varchar2_table(9) := 'EAB808880071F12CA511B03E7D21A009EC72B2C5076BD9634B91854CEB6FD41AE88D8008D01BBAED1B095402D666096402DAFA6D6BF6B0D7D62393176AEBAB8E8380081007C74A0A816A9D63274E1504B2F5BBD6EC4586EDF3B26D4CF53004448061F8AD';
wwv_flow_imp.g_varchar2_table(10) := 'EDE6F6F703A7CF9DF7DD5E6D2F83F701BD14F782B1769308500B4DB70982DFDFD0A42F7CABD34DCAE66A6420CB66208152214363782D020CC7B094E0839FB485F4A59C88F0812C649AA8F0670B369E633DD46611602882ABFDDCFEABAAFAE3D3966A7060';
wwv_flow_imp.g_varchar2_table(11) := '2394A9546820A07BDB45803D20FA5604BFBFFD4957485BFACAABDB874C64DBBC52214362582D020CC3AF08839F7465A0C8DAEDC8F6A9903FBB76932676222002EC8467F724B7BF5F4180FAFE186D9F0AE929301C6111600086FE06F6E9C900918D5BC354';
wwv_flow_imp.g_varchar2_table(12) := '482FC48D90ED5C90300176DA35FA6478FBBF7CED85E2EAB3CF4C5238CB1B18EAE2E7D4DE8D8008B01B9FDA597FFBD72E9A68624EBA4C6472B46344801E50CEF1C6D50FC77A3872B545045881D0F58FBF71CF7FF9EBC5A5EF3F7720E5916FFDA052DDEB54';
wwv_flow_imp.g_varchar2_table(13) := '0DAAD1888008D008D1FA82F0F63FF1F9C7D7174CD87BE7990BD569FA46A882A2534304E804D7FA626EFFF591897AEE18AF839E020E98964D11A02550B6CC07D941DEFEA6CF03673F69CDF2B7CCE95DA082A35543046805D3BD453EFDF137EFBDD983F924';
wwv_flow_imp.g_varchar2_table(14) := '0D7AF0639FAE0EF704AD06D5A8454004A885667362AEC175E68B5FDD545623AD1010015AC15414616A3124FDB9F9ABA78B6B3FFC6671F9C98B65A1CD584B553696F114B041BD0C1B12ED6A11A01D4E657E6D4BFBA63FFFBDF17C19F02FFEEC47C52B7FFE';
wwv_flow_imp.g_varchar2_table(15) := '9D892BDB8C4188BE44F069502578818DD82689002D11FDF7C05F5F4E605F79EA89C6D320026B1B17060B7C1A34D7542D5079165D11A0A51B482D6C69D7F4879B9FC0B6FDC73F70A6B8F0A5C78B47BEF6EDB27CF833970AC66C9EB5ECB17E9B3A4C83DAEC';
wwv_flow_imp.g_varchar2_table(16) := 'D19AA210015A4481FFF6A74FAA71E3173FA94E21D8CF7DE12BC591131FACC64E7EE262C1982781DF532D6C6878DDC2779686ADD94E8B001D5D7FFCA39FEAB8A328737CDB44B05B3BAC21818DF18ED0F529E075531A6448EEAE4580DDF894B33EFFF73F78';
wwv_flow_imp.g_varchar2_table(17) := '2A271B3E7C3ECFEDDFB07C2D156A5A1BCE77D52DDC9F633F21021C9C7B7CFEEF73ED31347ACFFBCF5462DFBCFE87AADDB5E175EEBA37A7F522C0C8DEF6B7F2BFFE7963D4D34272EA3DA0196E11A001231F44FE25B361DBD6E95BFF6826C0DFAE5EAEF676';
wwv_flow_imp.g_varchar2_table(18) := 'FDB6898D437544464E450468F0B64F25FC4B66C3B66A9A5BD907E54BBFFC693517365EFBE373D590DF530D766CDC7EEB6EC71DF92D170126F0B9FF21154F81975624F0C17EE7E6DF0BC6FCEDEFF77451D1EFF32FEF5D64E4B4560468F0B60F229FCF376C';
wwv_flow_imp.g_varchar2_table(19) := '5B9BE629E0FFFA042420D8AFFCF8BB05E5F99F3F5D30669B58CB1EEB176A8C868008301AB4EB82C9E709ECF5D1CD1EFFCC91B59B331A19030111600C546B6412D8FCFB6188E0737CDA8C31A79BBF06BC918645809180DD2516223CF48DEF15043C853663';
wwv_flow_imp.g_varchar2_table(20) := 'BBF6686E1C044480065C6FBB6F5252B89DBD8E5EF70633B39D1601B2757D1A868FADA5083036C2923F6B04448059BB47CA8D8D8008D080F0D177DC57ADE8FAD793AB8D1336BC8E5EF7095548EA281120297749D9D8088800B11195BCA41098310192C271';
wwv_flow_imp.g_varchar2_table(21) := '36CA0EF93704B331624245448006B0DF7578FF1D40C1D5005682D322C00EA7F18FE1FDBFADBDF597DFEF583DBF297E10860DF3D36C3E1A890035BE20707CF0D72C9BDD7048526CC096D9293A138544802D8E2060089C708ADFD4108E0DE9F32B1129FEAB';
wwv_flow_imp.g_varchar2_table(22) := 'CB21F2D8BB4D476CC126E655D6111001D6F128081402C686C3FFFB63AC60E5B74510AC143BABAA2335BCEED8846D91442F468C08E05C498010283644009D3CFB7071ECC4291B1AA58EF5720DA94C417446776CB0316CC346EBABD66F86AB6280C020406C';
wwv_flow_imp.g_varchar2_table(23) := '80C02180E8BFFBF849AAB2F4F98D6DE5C6893F4C676CC0163B1E1BB1D5FAB9D77A02AC228080203056CDF20F0143E0949DD5C7D1F79E587DCEFF8F7F01F63A630B369905D88ACDD6CFB9CE9E00040201614140A01030D6A7BEFFD83E01C6CCD9396B48F1';
wwv_flow_imp.g_varchar2_table(24) := 'BA799D91894DD8469B82CDD84E3BE7923501080002C10280002150ACEF6B726AEBC77A11367931EA30FFDF2613DBB0D1E6B01D0CAC3F877A6A1DB225008E27000C70028300B1FEAE7AEEEF0196FF6FB3011BB1D5E6C0E0F6C0FFF781C94AB1CE960038DE';
wwv_flow_imp.g_varchar2_table(25) := '1CC6ED4E60587F5B7DFADCF96AD8A71AD5E00137F87F0A980A4DB6308FCDB6DE636163B9D4591280DBDF3BF8239FBDE4BB5BDBE4D43E68E69406B5497F42A3BCCDFC95895C9F025912C0DF783E1D088324ECFBA7C05CD3A05DE94F688FB7FDFAEB77C2E9';
wwv_flow_imp.g_varchar2_table(26) := '2CFAD91120BCE94807FA787A4E695097F4C7DB8AEDFEA91662E3D72EB53D23024C03318F7B3BC9DF8036B6AB0ED3209F7AECDA37E69CD7A1AB3DA15EFEC918CE2DB59F1D01FCEFFAECE3549F06DD9AC15F8FF6B7FF507BFAEC4F7D4F7604F00EF33F2DF5';
wwv_flow_imp.g_varchar2_table(27) := 'E3BBDAFE29401A74902FC3FEF64767521A6A95F6086447009F0211CCEDA1DA5FE99F02737919EE9BFE780C3C36FBD62EBB951D0162B8D307CD413D05B8FD7DFAA3DBBF9F6745807EB815FEC61DFC14E8A1837FFFF0BAF41095F51611A0A7FBFD8D3BF553';
wwv_flow_imp.g_varchar2_table(28) := '80DB9F334D75AF8B8DA96E878008D00EA7ADABCE3FFA58353EE553C0A73EBAFD2B17F46A8800BD60BBB7897701FB4112373237F3BD99F13EFD199CADDB7F18D622C030FC0AFF8D1037F3985F8B229B334CE52E7FEDC1F6A85E47400458C7A373CF3F05D8';
wwv_flow_imp.g_varchar2_table(29) := '3C662AE46593FA2CE1F607B3832C224004F4FD4D3C562A44EA83EC08EA4A844340047060F469BE76FD4FC5CBD75E58DB4A9A42BAB23638A0832C647A119CC9D97E4CEDEE088800DD31AB76FCF5B7973782DF267DBA62637D6B2FCBFFCE7F91A02FA2FBFB';
wwv_flow_imp.g_varchar2_table(30) := '44807D2C5AB7FEF3C6CD82E07FE3E6ABD59E530F1C2E2E9C3E5A588092AEF05BDFAA053D1B61EA73F6F89182B34C1C244017EBABEE86C0A16ECBB59AE07FF137BF2EC2E07F704500D0F1C109090860C6FB14F6FAD4E7ECFB8E946238CB9F832E579F7DA6';
wwv_flow_imp.g_varchar2_table(31) := '40B772813E5A2370800468ADE36C16927313FC5E21029180B4B1A387EF5BBBA1096002D9E6DBD6EC61AFADE71C645B9F3319B33E35BAA1236D9576088800ED702A082CD20DBF9C1B9940F463B419F3C1492013D0CC35155E7859CB1E5B8B2C645ADF6AC6';
wwv_flow_imp.g_varchar2_table(32) := 'D0C1FAD4E888AEB4559A1110019A31DA087EF27C02CFDFC8A118829375364E405F7EF2626185FEB6B92B4F3D51F8396420CBD686353AF8770FE645025068574480069C78C124A06C1901C98B288167637535EBB8BDEBE69BC6EDACA675CC8767A1B39E04';
wwv_flow_imp.g_varchar2_table(33) := '20B3BB880035F8F04249F0F382694B086602CDFA6D6A6E6FF651DAAC27E8293C61FA9E65E740026CB0BEEA4D0444804D4CCA6F5378A10C839F60DEB2BC71887D145295B2ACBE2EF584A06DE3043DA5CD1366DBC19C833C9BC3067D4364686CD622408009';
wwv_flow_imp.g_varchar2_table(34) := '6903C1EF87092802CB8FCDB98DAEE8EC75C4266CF3636AEBFF0F50C600E90E857481B4A11CDCFB201521A0F6BAC954E88CEE5E616C8304143F9E733BEB2700A90185DB9142BA60C1607978DF54C4E41C648DEEA456D8627A40020A765BB1B91CEBAC0950';
wwv_flow_imp.g_varchar2_table(35) := 'E770D2872179789D5C3FEE83D28F8FD1C6166C1A4376EA32B323C0B640201829CC9136903E4CE158CEA44C711E67F034C046CA36FBEAC6B7ADED3B36B77DD911C0028160B0C20D49618EB4610A27710E6752A638CFCEC0468AD9EE6BC66D5D2E757604C8';
wwv_flow_imp.g_varchar2_table(36) := 'C5B1B2B31D0222403B9CB46AA10888000B75ACCC6A878008D00E27AD5A2802131260A108CAACA411100192769F941F8A8008301441ED4F1A01112069F749F9A10888004311D4FEA4111001A6709FCE982D0222C06C5D23C5A64040049802659D315B0444';
wwv_flow_imp.g_varchar2_table(37) := '80D9BA468A4D8180083005CA3A63B6088800B375CD32149BBB1522C0DC3D24FD4645400418155E099F3B0222C0DC3D24FD4645400418155E099F3B0222C0DC3D24FD46456044028CAAB7840B8128088800516094905411100152F59CF48E828008100546';
wwv_flow_imp.g_varchar2_table(38) := '09491501112055CF49EF2808880051600C84A89B0C02224032AE92A2632020028C81AA6426838008908CABA4E81808880063A02A99C920200224E3AA34144D4D4B1120358F49DFA808880051E194B0D410100152F398F48D8A800810154E094B0D011120';
wwv_flow_imp.g_varchar2_table(39) := '358F49DFA80844244054BD244C084C8280083009CC3A64AE08880073F58CF49A04011160129875C85C111001E6EA19E935090222400C98252359044480645D27C563202002C44051329245400448D675523C060222400C14252359044480645D370FC553';
wwv_flow_imp.g_varchar2_table(40) := 'D7E2FF000000FFFFE64CC38D000000064944415403002A47BB1B816C01EE0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10328422716419988332)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC9DDFABA5D759C7DF3981B6A993423A9D490DC504A791D8A1C61FB494D2A4937A2122D84BAFA488BD11448AF73233FF808808BD11A478E5A5';
wwv_flow_imp.g_varchar2_table(2) := '8288179A6912445AFC11A51AB423A9144D328E0133356D2073BA3FFB9C679F67AFFDEE7DDEFDEEF5AE1FEFFA0E67EDF57BADE7F93EEBF9AEB5DE77CF39479DFE090121D02C022280664D2FC58540D78900B40A8440C30888001A36BE546F1B01B4170180';
wwv_flow_imp.g_varchar2_table(3) := '8282106814011140A38697DA4200044400A0A020041A454004D0A8E1A576DB0898F622004342B1106810011140834697CA42C010100118128A8540830888001A34BA546E1B01AFBD08C0A3A1B410680C011140630697BA42C0232002F068282D041A4340';
wwv_flow_imp.g_varchar2_table(4) := '04D098C1A56EDB0884DA8B0042449417020D21200268C8D85255088408880042449417020D21200268C8D852B56D04FAB41701F4A1A23221D008022280460C2D3585401F0222803E545426041A414004D088A1A566DB086CD35E04B00D19950B81061010';
wwv_flow_imp.g_varchar2_table(5) := '016C31F2DD9B9FBBDE1F9EBB79F7A642B918F4DB6D8B999B2F6E9600CE9CFBB99BFF7BEBD9172CDCBBF5DC31E1E8C2D10BFDA1BB717441A15C0CFAED864D2D98ADCF48EC73D75B65826608008737C3B310CE9CBBBB71DC5DB86EA1D585D092DE66EB3312';
wwv_flow_imp.g_varchar2_table(6) := '3B7A8135C1FA305298131EBB74992D01E0F01813A3625C1CDE0CBF0B10D5B58B00EBC3488135C3DA610DB196E68ACAEC08006361381C1E6362D4B91A4F7A4D8B006B8735C45A8210208369674C3FFA2C08C09C1E23612C0C971E4ACD3877042003D61844';
wwv_flow_imp.g_varchar2_table(7) := '409883BE55138039BE9C7E0E4BB11E1D20020224402859F2F364AB9200E4F8E79955F52910800408359340750400D8DAF1532C6FCD31140148C0AE0643FB94D2AE1A0238DBF5BB1BA580273984804700226083F265A5A7AB200040D5AE5FFA52927C2000';
wwv_flow_imp.g_varchar2_table(8) := '0994721A409EF342F10470E2FCDAF5CF33A4EACB42002260ED9625D5A6344513000002E4A6D82A1102E523C0DA650D972C69B104007000583278924D089C87006B98B57C5EBB5CF545120080015C2E5034AF108889006B99351D73CCF3C61A5A5F1C0100';
wwv_flow_imp.g_varchar2_table(9) := '14800D5540ED84400D08B0A659DBA5C95A1401001040950692E411023110606DB3C6638C156B8CA20800806229A67184408908B0C6F94E4B29B2154300A531632906921CF343E0A10B1726FD32DB3E88154100383FCCB88FE06A2B046A4580FFADCA9A2F';
wwv_flow_imp.g_varchar2_table(10) := '41FE220840CE5FC252900C291160CD977015C84E00A530614AE36B2E210002255C05B21200CE0F1302868210680D8193AB40DC5F48BA2F865909605F61D55E08CC0D81DCA7806C04A0DD7F6E4B59FA8C4120F729201B018C014B7D84C01C11C8790AC846';
wwv_flow_imp.g_varchar2_table(11) := '00BAFBCF71294BA73108700A18D32FEC33269F850038FE8F11567D84C05C11C8F54A300B0168F79FEB32965E6311C8750D484E00B9986EAC61D44F08A440806B400EDF484E005D77D4EC1F624CB1903447CD088CF78DB15A1F8DED38B6DF43178E3F3FB6';
wwv_flow_imp.g_varchar2_table(12) := 'AFFA0981392390C337921300479D391B51BA0981B108E4F08DA404A0A7FF639786FAB58240EAE7004909A015234A4F21301681316F03C6CE45BFA40490E38E83920A424008F42390940072DC71FAD556A910281381D43E928C0052DF6DCA34AFA41202E7';
wwv_flow_imp.g_varchar2_table(13) := '2390D257921180DEFF9F6F78B51002FB227068FB840470A8A8EA2F045A41E028D997E58E5241AA0780A990D63CB52390D257921140ED4691FC42608E08242380D44F37E7682CE924043C0231D2C9082086B01A4308B48040CACD5204D0C28A928E42600B';
wwv_flow_imp.g_varchar2_table(14) := '02490820E57BCD2D7AAA58085485402A9F49420055212F6185400508C4125104100B498D23042A44400450A1D124B210888580082016921A470854888008A042A349E4B61188A97D2202384AF6DDE698E0682C21900F81343E73944F41CD9C1381D7DF7E';
wwv_flow_imp.g_varchar2_table(15) := 'B77BE5BFEE2F03E99CB268EE7C088800F2619F6D661CFE8D05019800A429B3BCE276101001B463EBA5A6383A0EBFCCB80FCAA873454A1688406C914400B1112D783C1C1C47DF262275B4D956AFF2F9212002989F4D7B35C2B171705F79EDB35FE808BE8C';
wwv_flow_imp.g_varchar2_table(16) := '36B4F5654ACF170111C07C6DBBD20C87C6B157058B048EFFC1472F7704D28BA2D50F6DE9B32A5062B6088800666BDA13C570641CFA24D7758F5E7E6CB9EBE3F856465A246068941B4F21D9D114836ACC3210089D1FA93EFEE9EBCB5D9FB40F90C0A77EE9';
wwv_flow_imp.g_varchar2_table(17) := '57960461E510C7FD77DFB3ACE21922200298A1515109C7C581495B0877792BF7F1E34F5DF3D9EECEFFBCD331D65AA132B3414004301B53AE2BD2E7FCECF2EBAD3673B40989221C6BB3974A6A45400450ABE576C87DE7DE62D7FEC1D9D1FD89A73FD97BEC';
wwv_flow_imp.g_varchar2_table(18) := 'DF360424401FABBFBF188B312DAF383D0253CD2802980AD94CE372EFC7616D7A1CF9CAD54F5876704C1FFA5A07C6646CCB2B9E0702228079D871A9050EEA8FEB38308EBCAC1CF1415FDE1A5857C6D6F30043631EB108601E765C6A81832E13A71F38F069';
wwv_flow_imp.g_varchar2_table(19) := '7274C45B034F023C141C3D983A16878008A038938C1388DDDFF70C1FE4F9BA7DD31B6F0616CF18F61D43EDC72330654F11C094E8261A1BE7F7BB3F477F1EE4C59A9EB118D3C6D3F30043A2FE580450BF0DBBD0F9631CFD435818D35F059853CF034294EA';
wwv_flow_imp.g_varchar2_table(20) := 'CB8B00EAB3D99AC4ECFEBE0047F5F998E9F02A0009C41C5F63A5474004901EF36833E2FCDE09FD313DDA246EA0BEAB804E010EA00992530F2902981AE109C7F7CECFF17CCADDDFD4600EE6B2BC97C1CA14D7838008A01E5BAD49CAEEEF0B3E74E98ACF4E';
wwv_flow_imp.g_varchar2_table(21) := '9AF657013D109C14EAC90717014C0EF13413F89D97A33F3BF334336D8ECA5540A7804D5C6A2C11015468B570F7FFBF7B6F76DFFEC6EDA421842D9429AC577E7F0452F41001A44039F21C7EF767E8B7EEBED1E508CC6D0199F440D0D0A8271601D463ABA5';
wwv_flow_imp.g_varchar2_table(22) := 'A425EFB490C052487D54838008A01A539D08EA9DECA33FF973DDB52F7E397B3891ACEB78206869C575202002A8C34E4B29C3DDFFE9DFF8BDEEF2CF7F296B78E4EA4F2F65B30F5D030C89C3E254BD4500A9908E30CFF7DCEFE763E78F30E4C1437CE0C967';
wwv_flow_imp.g_varchar2_table(23) := '3A4E2236903FA15899E272111001946B9B35C9D8594B3D623FF98BBFB6921519917555A044D10888008A36CF997038D659AE5B1EFB7D3E675AA7809CE81F36B708E030FC92F5F647EB528EFF5EF9F014E0EB94DE0F8194AD450029D11E3957F8F08F077F';
wwv_flow_imp.g_varchar2_table(24) := '23875AEBF6FDD75E59CB1F92E114E0FBEB1AE0D128372D0228D736BD921DBAFBE3F4AF7EF52BDDEDDF7AB6FBDBDFFDCD654C9AB2BB7FF5B5DE398716EA61E050A4CA69270228C7165B25F1C7FFAD8D0654E0E038FDEBFFFA771BAD29FBD69FFE61479B8D';
wwv_flow_imp.g_varchar2_table(25) := 'CA8105BA060C04AAA0662280828CD1274A78941E7BFC6797C7C1FBE6F065B4E134E0CBC6A643D9C78ED352BFD4BA8A005223BEE77CFEE9BF3F62EF334CB8AB5FFAD893DD33BFFCA5EE33BFFE3BCBF0E39FBADE516663721A08FB58DDAE98E7005E462FFB';
wwv_flow_imp.g_varchar2_table(26) := 'AE7EAACB878008201FF68366F65FFEB9F4133F33A88F6FC49D9F5DDDCA70F6A77EE157BB872FFF981575577EEAD98E32EAAC903EF4B5FC98D8CB3EA6BFFA4C8F8008607A8C0F9AC1EFA2E1D76E870CFCF69D7F5C6B86B3AF15B80C75FE24F0DA5FFC91AB';
wwv_flow_imp.g_varchar2_table(27) := '1D96D47380613895D24A04508A257AE408EFD01CB17B9AED2CBAF76FFFB0AAF73BFCAA30487CEC673F1F94EC970D65BCEFBEBEBCDF48EDB5CEA1B1082007EA03E7F4BBBFBF5B0FECBE6CC67D7E99587C3CF2A34F2C3E87FFF8BEC37B756BFF37609F7E6A';
wwv_flow_imp.g_varchar2_table(28) := '9B1E0111407ACC47CD38E6FECF44FB12C7DBFFFD1DBA450BB15E6146134803AD2120025883A3AC4CEC8768DFFDFBAFEFA5E0B52F7E79AFF6D6782C59597FC5E9101001A4C37AEF99FC1560EFCEA71DFC43B97BDF7DAD7BE7EE7F9ED66C46D4FDC7376F6F';
wwv_flow_imp.g_varchar2_table(29) := '56EC59E21F56C6D061CFE9AB6C9E4B6811402EE4F79CD73BD53E5D3F10FC7FFD57FEEC6BDD9BFFF4D2C610387F784218FBA5A370703D080C1129272F0228C7166B92844E8323AF35D823E34F0174639787042CFCFB5FFE7107317042A09E30F6F84FDF43';
wwv_flow_imp.g_varchar2_table(30) := '64A5BF423A044400E9B0CE36130E193A342460C13B3E42D236D6EECF780AE522200228D7365125C3A171EC5D83F2C6E033BFFD07517ED90863ED9A4B756708E44C890072A2BF63EEFB3F786F551BCB992081EBBFFFD2EAB708332E0162C0F1F925A39C16';
wwv_flow_imp.g_varchar2_table(31) := '5613474A785D220DA961222120028804644DC34004041C9E407A0AC7AF099356651501B46A79E92D0416088800162094FEA32FD6946EA1F1F2E5EE2902C86D8101F3DF73FFA16740F3229A88B48A30C3B9428800CE85480DC6205023698DD1B3F63E2280';
wwv_flow_imp.g_varchar2_table(32) := 'DA2D28F985C0010888000E006FCAAE17DFFFD094C36BEC02102841041140095698B90C22B3720D2C0228D7362BC9C6FE628ED500191235CA9C01A6EC538A00B29B400208817C088800F261BF73E6F037E91CFA1B7A774E16B9329435D425F274550E578A';
wwv_flow_imp.g_varchar2_table(33) := 'D02280522CE1E4B873EF9DAEE6EFCF87BF89185DD0C9A9A864210888000A31848981A3E03096B738742A2B3F2466A7261C32C6D0BEE8846E43DBAB5D1A04440069701E340B0E82A3F4358EFDC51AFEF20F7F27902012E843BC8D32114021760E9DFFD1CB';
wwv_flow_imp.g_varchar2_table(34) := '8F75D73EFB8524D2C53E5DF057854CF0279EFE64872E9687E0D0D5F22DC625E97C549230ADCA8243E018A63F0EF3F14F5FB7EC32AEF5B5DAC50F5FEED0059D968A2C3ED0159D1749FD6446400490D90038020E6162E028380CF90F3E7A996815521DD557';
wwv_flow_imp.g_varchar2_table(35) := '138E4870B5F0DD4C07744237AB436774B7BCE23C088800F2E0BE9C1507C0119699C5070E82A32C92AB1FCA2C33E66FF559DF1CB1979DF9D1CD97A13B1850A790070111401EDCBBD7DF7E77ED551F8E818384E27CE8D295B0A8E8BC7F58D9273B3AA2AB29';
wwv_flow_imp.g_varchar2_table(36) := 'D11A0998DEA5C422800C96C0F9FD976370081CA34F14EED0565EC373002FA397DD7420465774264D8004C084B4425A04440069F15EEEFC439D1FD1EC0E4D9A50F273806DF77FE40E43480260221208519A3E2F02981EE3B51958E856C02E8823587E5B4C';
wwv_flow_imp.g_varchar2_table(37) := '3BABABE53900AFFF4CE66D31BA7BDD3C36DBFAA83C2E022280B878EE1C2DDCE11E7FEADACEF656E9DBF923B6D59712FBF7FF4365F2BAD167CE0F05D1AFB42002486811BFC3B14386C7FB6DA284ED4ABC0684C7FF2B573FB14D9DB57274030B2BE479C0FD';
wwv_flow_imp.g_varchar2_table(38) := '77CFFE2682952B9E060111C034B86E8C1AEEFE431DC406F247E5D2AF01DEA14DFE5DF1BE58EC1A4B75FB212002D80FAFD1ADBFE776B57D1D8449FD51996B4069A7007FFCDFF6F41F3DB6054F70FEA4B4ADBDCAE32020028883E3B9A370B43DB7D18E061C';
wwv_flow_imp.g_varchar2_table(39) := '95BD9394740A088FFFC8BA4395DE2A4F708762D53B41E6C252A7170124B04C78A71D7BE4F54EC2292081E883A6F0BBFF98D30D9384A41162461B85F8088800E2633AD98838893F05843BEF6413EF183894612CB9ED9842551322200298105C1BDA1F69BD';
wwv_flow_imp.g_varchar2_table(40) := '035BFD3EB1FF7AEDBD02FE62508CDDDFF43F141B1B47F170044400C3B12AA2A5DF61B906843B704A21C3B9BD6C87CAE149F3D0B172F72F797E1140C9D6D9229BDF29FD0EBCA5F964C57EEEB177FFC984D3C0831010010C82A9AC467C85D64B14EEC4BE6E';
wwv_flow_imp.g_varchar2_table(41) := 'AA743867CCDD7F2A9935EE260222804D4CAA28F13B2E3B71EAEF0530A701E565B132C575202002A8C34E1B52B2E3FAAB40CAEF05F8DD1F1990654340152C1128FD430450BA8576C8177E2F20C52900E7F7BBBF7F2BB1435455158A8008A050C30C112BFC';
wwv_flow_imp.g_varchar2_table(42) := '5E00BFE27B48BF43DA78E7E7E8AFDDFF1034F3F71501E4B7C14112843BF0AB5FFDCA41E3ED5DD0D0FE0000080C49444154EACCEEBFAB5E75F5212002A8CF662B89DFBCF32FDD775EFDE7559E04DF0D98E22A80F3FBDD9FB9981B19482B6C2250438908A0';
wwv_flow_imp.g_varchar2_table(43) := '062BF5C888E3E1803D551D5781D824103ABFCD8B0CC86279C575212002A8CB5E4B69BFFD8DDB1B3BFF638FBC6F59671F31DF0A84D78AAB1F79D8A659C62281250C557E88002A331BCEFFD6DD3756525F7CFF431D0EF9D10501105B055781D071AD6E9F98';
wwv_flow_imp.g_varchar2_table(44) := 'A33F63591F88E6E2FB4EE6646E2B870490CDF28AEB40400450879DBAFF7FEB6EF7CD3FFF936EC3F92F3DDCE190A8418C839226E0B83830E93181BEFEE8CFD8100D6331D755E65E10107902B22123B2926F39D4A2BB08A0024BE150DFFA9BBF5E931467C4';
wwv_flow_imp.g_varchar2_table(45) := '01D70A17191CD4EFCC38308EBCA8DAEB873EF4B54ECCC7D896B71819A8B33C31B2EAB90048941F440085DB0847C2A1BC98385C9F335A1B9CB28F04706A0BFEBF1293B67262AE0EDEF91977D77CD42113ED2C70254076CB2B2E130111409976594A8503E1';
wwv_flow_imp.g_varchar2_table(46) := '48CBCCE9078E86C39D66B746B4F39538B40F5C0FAC9EF4B63ADAF8670BE4FB02328573223B3AF4B5575919088800CAB0C386143C50C3817C058E88A3F9B26D69EEE8CF3C7EB1F327816D6DB795D39739196B5B1B5F8E6CB4F765E8D01A0978FD4B4F8B00';
wwv_flow_imp.g_varchar2_table(47) := '0AB410CECF0335136D5F47B47EC45C07D899098C63813A0B5666316D7164FA0E75FED5587A43605054118B000A32130FFB788ABEE1FC3C6D5F38D65851D9990938B4059CDCC6FB91C5D8564E4CDB7D1DDFC622A62FE34028E409E8846EE8485EA10C0444';
wwv_flow_imp.g_varchar2_table(48) := '0065D861F99AAFEF611F8E5488887B8B81EC9E6818001D7525008932820820A31DD80D091CF9710C2F0A8EC34EECCB6A4CA303BA78D9EDB9004480FEBEAEF6746DF28B00125BCC8EC21C87717A02655E0C1C06C7F16535A7D1059DBC0E900001FDC18210';
wwv_flow_imp.g_varchar2_table(49) := 'E2E0DB2B3D0D02228069705D1BD5DF85D72A820CED78F886C30455D567D189B712211154AF58E50A88001218908762DBA6C1E909383E77E65D6DB78D31A69C39C7F43BB40F44000910B68D856CB4DB56AFF278088800E261B9732476BFA5937FE4E1E57F';
wwv_flow_imp.g_varchar2_table(50) := 'DE21BD2C5B3CE14FE9F8262444C3FC84D4CEC67C04E62680C55A58606272D614D7286B22027870BB467062CB8CD3F9107BFC5AC7F39890AE558FB872A7F199440410171A8D260484401C0444007170D42842A04A044400559A4D42978640ADF288006AB5';
wwv_flow_imp.g_varchar2_table(51) := '9CE41602111010014400514308815A11484200976FBEACB700B5AE10C99D0581543E938400B220A849854022046A9E2619015CE88E750AA879A548F65922908C0066899E94120213209072B314014C60400D29046A41201901BC777CE1EBB580223985C0';
wwv_flow_imp.g_varchar2_table(52) := '5004A66897D257921140D7A5F96EF31406D1984260AE08242480B94228BD84406C04D26D96C90820D57BCDD8A6D07842203502297D2519010062CAA79BCCA72004A644608AB153FB4852029802308D2904E68440CA0780E0969400DE3B3EBEC5A40A4240';
wwv_flow_imp.g_varchar2_table(53) := '0894814052024879B729035E492104F643E0F2CD176FEED7E3B0D64909005153DF7198534108C446608AF172F8467202487DC799C2501A53084C81400EDF484E00FA42D0144B4763CE038174EFFF0DAFE404C073801C471D5358B1102815017C23B56CC9';
wwv_flow_imp.g_varchar2_table(54) := '090005F5360014146A45600AB91F1C7759DE906521801C4C3785D134A610888540EAA7FF2677160260725D03404141082C9E8A65DAFDC13E1B01E81A00FC0A42202F02D908806B804E01798DAFD9F74720760FEEFEB98EFFE8928D00985CA70050501002';
wwv_flow_imp.g_varchar2_table(55) := 'F910C84A003A05E433BC66CE8F40EEDD1F04B2120002E814000A0A2D2290F3E86F786727004E0130A109A45808948A404CB94A59F3D909005061423D100409851610C0F959F325E85A04010084AE02A0A0D00202A5383F58174300BA0A600E85B923C0EE';
wwv_flow_imp.g_varchar2_table(56) := '5F928EC51000A0C08CA501845C0A42200602AC6DD6788CB1628D511401A01400011469052130170458D3ACEDD2F4298E000008A0008CB48210A81D01D6326BBA443D8A24008002308023AD20046A458035CC5A2E55FE620900C0000E00492B08815C088C';
wwv_flow_imp.g_varchar2_table(57) := '9D97B5CB1A1EDB3F45BFA2090000001020492B08815A1060CDB2764B97B77802004080BC74E3C50B804A5E4108948A005F687B70FCE079D66CA9327AB9AA200013185045028686E2D210606D7EF8C64B0BE77FF97669B26D93A72A0240094840A7019050';
wwv_flow_imp.g_varchar2_table(58) := '4881C090396ADBF5BD4ED51180090F11C0B8042B532C045222608E5FDBAEEF31AA960050021220400204CA1484C0D408CCC1F10DA3AA09C094800408BA1A18228A6323604ECF1AAB79C70F7199050178A5CE88E0C1F39C0A309CAF575A080C4580B5C31A';
wwv_flow_imp.g_varchar2_table(59) := 'E2A9FE9C9CDEEB3F3B0230E5F8DF8590018683B54F0CD9DDC2A8D646B110F008B03608383C6B86B5C31A622DF976734ACF960042239D18F2C59B1815E362644F0A183EECA3FCFC10C0CE164EECFF6071527CF03C6B82B54198B3C387166D860042C531B2';
wwv_flow_imp.g_varchar2_table(60) := '27050CCF22B0704210278B633DDDDD3A59388ACBC4A1CF66270E8E6DB1B38513FBBF7C9BB510AE8F56F2CD12C079066651F487176F9E2C1CC565E270E2D0A1EDCEB37758DF4A5E04D08AA5A5A710E8414004D0038A8A84402B0888005AB1B4F414023D08';
wwv_flow_imp.g_varchar2_table(61) := '88007A405151DB08B4A4BD08A0256B4B5721102020020800515608B4848008A0256B4B572110202002080051B66D045AD35E04D09AC5A5AF10700888001C184A0A81D6101001B46671E92B041C0222000786926D23D0A2F6228016AD2E9D85C029022280';
wwv_flow_imp.g_varchar2_table(62) := '532014098116111001B46875E92C044E1110019C02A1A86D045AD55E04D0AAE5A5B710582020025880A01F21D02A022280562D2FBD85C0020111C00204FDB48D40CBDA8B005AB6BE746F1E011140F34B4000B48C8008A065EB4BF7E611100134BF04DA06';
wwv_flow_imp.g_varchar2_table(63) := 'A075ED7F080000FFFF8BF42919000000064944415403001BEF39A6A2F5A70A0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10328423004428988333)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000001BC494441547801EC94CF4B024114C71F656AA6A5B64A1844521084E1A95B75E9D8B57BF7FA2BFA0BA24BD728E85C9708823A08419DAC8B874812897EA8DBC135';
wwv_flow_imp.g_varchar2_table(2) := 'D08D34BF033BAC1DDC99D983102BBC9DEFBC19DFFBCCDB9D37A4EFAE7506694334E09F07E055C0AB80AB0ABC1B26C1DCDC646500240E4E2F90B6B4E20A4209C04A9E9C5BA4502C410069983F4A855002F0452659B24AB140304C3EBAAF03A3AC4903E0F4';
wwv_flow_imp.g_varchar2_table(3) := 'D1E50D4A6F1FF45866679F54AA200D801326D6B730D0DBD91E334C82B3596AA7329052260D104A67598266E981BE8D4F66CCA1F85006C0894753F3945CDDE4A92D38EE1010D200FA639E87C5AB000877280829007C80FD7200CE69CFDFFF0B032030EE7B';
wwv_flow_imp.g_varchar2_table(4) := 'A063F218F80E6096036BD8D390E809C200135A92D078C2F104D9935AC9AB57476C1D7B9AFEA8E5761C85015A81180B86CEA7DF9D336D7FF8DA2D3EF58D6B5C3B0961007B20537F219CD8F241976F2FADA9D4280D80D6EBAB3D51EDFA984A17876414EF99';
wwv_flow_imp.g_varchar2_table(5) := '8E77EABC2DCB100803D4F50ABDE67314AD3F53D83F4C53113F8D550BD4BC39613ADCF561AD9C3B25EC158510069819F9228D8C9EB8480AB33B0186BD765F3F2D0CD02F889B350FC0ABC0FFAF80D30DF9050000FFFFD96E361F000000064944415403000A';
wwv_flow_imp.g_varchar2_table(6) := '73E9A1A10586D80000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10328422195846988331)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECDDDFEB74DB5D1FF041211A7B6289C713AD480D4D2CD6838D562A22A43DD88BD29BFA171429F5A654440A5EF6A2F4B648918237B6127AE5A5';
wwv_flow_imp.g_varchar2_table(2) := '8520BD88A4A44868B4364A6A309E9288B489274FBDC8931E73E8A17EDFDFF3CC73BECF7C6766AD99D93FD6DAEB15CE7E6666EFB5D75A9FD7DACCFAEC1FF3CD373DF9977FE7FF5B1838061C038E01C7806360AC63E09B76FE478000010204080C26B0DB49';
wwv_flow_imp.g_varchar2_table(3) := '00861B72011320408000010980638000010204080C2790805D0188828500010204080C262001186CC0854B80000102A30BBC13BF04E01D07FF122040800081A1042400430DB760091020406074817DFC1280BD845702040810203090800460A0C1162A01';
wwv_flow_imp.g_varchar2_table(4) := '0204088C2EF06EFC1280772DBC234080000102C308480086196A8112204080C0E8020FE397003CD4F09E00010204080C2220011864A0854980000102A30BBC18BF04E0450F9F0810204080C010021280218659900408102030BAC061FC128043119F0910';
wwv_flow_imp.g_varchar2_table(5) := '204080C000021280010659880408102030BAC0E3F825008F4DAC2140800001029B1790006C7E88054880000102A30B1C8B5F02704CC53A0204081020B0710109C0C60758780408102030BAC0F1F82500C75DAC2540800001029B1690006C7A7805478000';
wwv_flow_imp.g_varchar2_table(6) := '0102A30B9C8A5F02704AC67A0204081020B0610109C0860757680408102030BAC0E9F82500A76D6C2140800001029B1590006C7668054680000102A30B9C8B5F02704EC7360204081020B0510109C0460756580408102030BAC0F9F82500E77D6C254080';
wwv_flow_imp.g_varchar2_table(7) := '0001029B1490006C7258054580000102A30B94E2970094846C2740800001021B1490006C7050854480000102A30B94E39700948D942040800001029B1390006C6E48054480000102A30BD4C42F01A851528600010204086C4C4002B0B101150E01020408';
wwv_flow_imp.g_varchar2_table(8) := '8C2E5017BF04A0CE49290204081020B0290109C0A68653300408102030BA406DFC12805A29E50810204080C0860424001B1A4CA110204080C0E802F5F14B00EAAD942440800001029B1190006C6628054280000102A30B5C12BF04E0122D650910204080';
wwv_flow_imp.g_varchar2_table(9) := 'C0460424001B19486110204080C0E80297C52F01B8CC4B690204081020B0090109C0268651100408102030BAC0A5F14B002E15539E00010204086C404002B081411402010204088C2E7079FC1280CBCDEC418000010204BA179000743F84022040800081';
wwv_flow_imp.g_varchar2_table(10) := 'D105AE895F02708D9A7D081020408040E7021280CE0750F709102040607481EBE297005CE7662F0204081020D0B58004A0EBE1D37902040810185DE0DAF82500D7CAD98F0001020408742C2001E878F0749D000102044617B83E7E09C0F576F624408000';
wwv_flow_imp.g_varchar2_table(11) := '0102DD0A4800BA1D3A1D2740800081D1056E895F02708B9E7D091020408040A70212804E074EB709102040607481DBE29700DCE6676F0204081020D0A58004A0CB61D36902040810185DE0D6F82500B70ADA9F000102040874282001E870D07499000102';
wwv_flow_imp.g_varchar2_table(12) := '044617B83D7E09C0ED866A204080000102DD094800BA1B321D2640800081D105A6885F023085A23A08102040804067021280CE064C770910204060748169E297004CE3A8160204081020D0958004A0ABE1D25902040810185D60AAF825005349AA870001';
wwv_flow_imp.g_varchar2_table(13) := '02040874242001E868B07495000102044617982E7E09C074966A224080000102DD084800BA192A1D2540800081D105A68C5F0230A5A6BA081020408040270212804E064A370910204060748169E397004CEBA9360204081020D0858004A08B61D2490204';
wwv_flow_imp.g_varchar2_table(14) := '0810185D60EAF82500538BAA8F000102040874202001E860907491000102044617983E7E09C0F4A66A244080000102CD0B48009A1F221D2440800081D105E6885F023087AA3A091020408040E3021280C60748F70810204060748179E29700CCE3AA5602';
wwv_flow_imp.g_varchar2_table(15) := '04081020D0B48004A0E9E1D13902040810185D60AEF8250073C9AA970001020408342C2001687870748D000102044617982F7E09C07CB66A264080000102CD0A48009A1D1A1D2340800081D105E68C5F0230A7AEBA091020408040A3021280460746B708';
wwv_flow_imp.g_varchar2_table(16) := '10204060748179E39700CCEBAB760204081020D0A48004A0C961D12902040810185D60EEF82500730BAB9F0001020408342820016870507489000102044617983F7E09C0FCC65A204080000102CD0948009A1B121D2240800081D10596885F02B084B236';
wwv_flow_imp.g_varchar2_table(17) := '08102040804063021280C60644770810204060748165E297002CE3AC150204081020D0948004A0A9E1D01902040810185D60A9F825004B496B870001020408342420016868307485000102044617582E7E09C072D65A224080000102CD0848009A190A1D';
wwv_flow_imp.g_varchar2_table(18) := '2140800081D105968C5F02B0A4B6B608102040804023021280460642370810204060748165E397002CEBAD350204081020D0848004A08961D00902040810185D60E9F825004B8B6B8F0001020408342020016860107481000102044617583E7E09C0F2E6';
wwv_flow_imp.g_varchar2_table(19) := '5A244080000102AB0B4800561F021D2040800081D105D6885F02B086BA360910204080C0CA021280950740F30408102030BAC03AF14B00D671D72A010204081058554002B02ABFC609102040607481B5E29700AC25AF5D0204081020B0A2800460457C4D';
wwv_flow_imp.g_varchar2_table(20) := '13204080C0E802EBC52F0158CF5ECB040810204060350109C06AF41A2640800081D105D68C5F02B0A6BEB60910204080C04A02128095E0354B80000102A30BAC1BBF04605D7FAD13204080008155042400ABB06B94000102044617583B7E09C0DA23A07D';
wwv_flow_imp.g_varchar2_table(21) := '020B0B3C7DEBEDDDEB4FDEDC7DF67F3DBD5FBEFCB5B716EE81E6081068414002D0C228E803818504EE27FFAFBEB97BFA8DB79FB7F895BB0420C940B63D5FE90D0102330BAC5FBD0460FD31D003028B08E44CFFF5BBC9FF5463D99632A7B65B4F80C0B604';
wwv_flow_imp.g_varchar2_table(22) := '2400DB1A4FD110382A90893D67FA47373E58993229FB6095B70408CC20D0429512801646411F08CC2890093D137B6D13299B7D6ACB2B4780409F0212803EC74DAF0954096422CF845E55F841A1EC937D1FACF2960081C904DAA84802D0C638E80581C905';
wwv_flow_imp.g_varchar2_table(23) := '32816722BFB6E2EC9B3AAEDDDF7E0408B42D2001687B7CF48EC0550299B833815FB5F3839D5247EA7AB0CA5B02046E1468657709402B23A11F042612C8849D897BA2EA76A92B754E559F7A081068434002D0C638E805814904325167C2AEA9ECFDAF7CD7';
wwv_flow_imp.g_varchar2_table(24) := '2E4B4DD9D499BA6BCA2A4380C0398176B64900DA190B3D2170934026E84CD4359564E2FFF08FBDB6CB92F735FBA4EEB4515356190204DA179000B43F467A48A0289089391374B1E05D814CF899F8EFDEDEFF97F75977FFA1F04FDA485B85623613207042';
wwv_flow_imp.g_varchar2_table(25) := 'A0A5D512809646435F085C219009391373CDAE99E833E11F96CDBA6C3B5C7FEC73DA4A9BC7B6594780403F0212807EC64A4F093C12C8449C09F9D186232B32C167A23FB2E97E55B6A5CCFD87C23F69336D178AD94C80C00B026D7D9000B4351E7A43A05A';
wwv_flow_imp.g_varchar2_table(26) := '20137026E29A1D32B167822F954D99942D95CBF6B49D3EE4BD850081FE042400FD8D991E13D865E2CD045C4391093D137B4DD99449D9EC93F7A5257D485F4AE56C274060B76BCD4002D0DA88E80F81824026DC4CBC8562F79B33916742BFFF70C13FD927';
wwv_flow_imp.g_varchar2_table(27) := 'FBD6EC92BEA44F3565952140A01D0109403B63A127048A024FDF7AFBFE0FF3140BDE15C8049E89FCEEED55FF65DFEFFB811FAADA374940FA5655582102430AB417B404A0BD31D12302470532C1BEFED5378F6E3B5C99893B13F8E1FA4B3F7FE0433FB84B';
wwv_flow_imp.g_varchar2_table(28) := '5D35FBA56FE9634D59650810585F4002B0FE18E801812A814CB03505336167E2AE295B532675A5CE9AB2E9A324A0464A99D1045A8C5702D0E2A8E813810381D79FD49DF9E7B27F26EC83DD6FFE983A53774D45B91D50534E190204D6159000ACEBAF7502';
wwv_flow_imp.g_varchar2_table(29) := '45814CFE4FBFF176B15C26E8292EFB9F6A2875A78D53DBF7EBD3D7F479FFD92B01026D0A4800DA1C17BD22702F90A7EB33A1DE7F28FCF33DDFFF6AA1C4ED9B6BDB489FD3F7DB5B5403010273094800E692552F811B053281D65E4E7FF5277E72F76DEF7F';
wwv_flow_imp.g_varchar2_table(30) := 'E5C616CBBBA78DB4552EB9BBFFB54262A829AB0C812D0BB41A9B04A0D591D1AFA1053271D64EFE79402F13F35260692B6DD6B497183C145823A50C81E5052400CB9B6B914051201367B1D05D814CC47940EFEEEDA2FFA5CDB45DD3A85F06D42829B35D81';
wwv_flow_imp.g_varchar2_table(31) := '76239300B43B367A36A840ED037499803311AFC594B6D3879AF66B139A9ABA942140601A0109C0348E6A213089402EFDE701BA52659978330197CACDBD3D7DA8FD6540629BBB3FEA27D09A40CBFD9100B43C3AFA36944026C89A33E54CB899785BC1A9FD';
wwv_flow_imp.g_varchar2_table(32) := '7960624B8CADF45B3F088C2E200118FD08107F130299183341D67426136E4DB925CBD4FE3C30317A2870C991D1D6BA026DB72E01687B7CF46E10814C8C35A1D6FE04AFA6AE29CBE49701B57DCB438153B6AD2E0204AE1390005CE7662F029309E4ECBFA6';
wwv_flow_imp.g_varchar2_table(33) := 'B2DCF7CF445B53768D32E95BFA58D376ED838E35752943A05581D6FB2501687D84F46FD30299FC6BCEFE33B1B674DFFFD4A0A48FE9EBA9EDFBF579D031B1EF3F7B254060790109C0F2E65A24702F907BE135937F6B0FFDDD77FECC3F4902D2E73345EE37';
wwv_flow_imp.g_varchar2_table(34) := '25F618DC7FF00F81CD09B41F9004A0FD31D2C38D0AD4DE0BAF7DC0AE25A6DA3E270968A9DFFA4260240109C048A32DD666046A2F7FE7727AEEAD37D3F1CA8EA4CFE97BA9B85B012521DB7B15E8A1DF12801E46491F372590C9BFE6CC3713682EA7F71A7C';
wwv_flow_imp.g_varchar2_table(35) := 'FAEE5640AFA3A7DF230848004618653136255033F9A7C39940F3DAF352FB370B6A6F87F46CA1EF2309F411AB04A08F71D2CB8D08E4ECBF26949CFDD794EBA14CF5DF0778F2660FE1E82381CD08480036339402695D20937FCDD97F26FF2D9CFDEFC7E392';
wwv_flow_imp.g_varchar2_table(36) := 'E701FC2A60AFE6B567815EFA2E01E865A4F4B37B819AC93FF7CCB734F9EF072D3125B6FDE753AF6E059C92B19EC0F4021280E94DD548E09140CEFE1FAD3CB2A2F69EF9915D9B5F55FBD3407F25B0F9A1D4C1B302FD6C9400F433567ADAA94026FF9AB3FF';
wwv_flow_imp.g_varchar2_table(37) := '5CFAEF34C4AA6EE75640CDF300F969A05B0155A40A11B849400270139F9D0994056A27FF5C262FD7D6778924016E05F43D867A7F5EA0A7AD12809E464B5FBB13C8D97F4DA74798FCF70EB5B7396AEDF6F57A2540E0320109C0655E4A13A816C865ECDAB3';
wwv_flow_imp.g_varchar2_table(38) := 'FFEA4A3752B0E67647EC62B89190853184405F414A00FA1A2FBDED4820F7B24BDDCD4438D2D9FFDE2331D7DC0A4812B0DFC72B0102D30A4800A6F5541B817B815CBEAE99BC5EFA8E57EECB8FF84FCDAF029244B90A30E2D1D167CCBDF55A02D0DB88E96F';
wwv_flow_imp.g_varchar2_table(39) := '170235937FCEFEF3505C1701CDD0C9C41E8352D53596A53A6C2740E0B18004E0B18935046E12C8D97F4D05B90C5E536ECB656A0C7215A0D674CB56626B5DA0BFFE4900FA1B333D6E5CA0E68CB5E6CCB7F13027EB5ECDDF0688A95B019391AB88C0BD8004';
wwv_flow_imp.g_varchar2_table(40) := 'E09EC13F04A611A83953CDE45F73E63B4D8FDAAF25B7023C10D8FE38E9E179811EB74A007A1C357D6E5220937FCE544B9D33F93F16F240E063136B08CC2D2001985B58FD041E08E4ECFFC1476F9F09E42A408D4D4D82F5AC4A2F041614E8B32909409FE3';
wwv_flow_imp.g_varchar2_table(41) := 'A6D78D0938FBBF7D407265A4742B200F047A16E0766B3510888004200A16020B08D49CE12ED08DA69BA8B915E02A40D3433864E77A0D5A02D0EBC8E9773302B567FF5FFAFCEFEF3EF3F15FB39C31F8DC6FFD66715C5D0528122940A04A400250C5A41081';
wwv_flow_imp.g_varchar2_table(42) := 'D302CE484FDBCCB585F95CB2EABD5CA0DF3D2400FD8E9D9E372090B3FF06BA315C175C0518EB4EF06900001000494441546EC8053C838004600654558E23E04C74BDB166BF9EBD96DF15E8F99D04A0E7D1D3F755059CFDAFCABF7315605D7FADF72F2001';
wwv_flow_imp.g_varchar2_table(43) := 'E87F0C45B092C0D7DF7A7BA59635BB177015602FE1751D81BE5B9500F43D7E7ABF9240CEFE7306BA52F39A7D269031F077019E61782170A18004E04230C50910684BC05580B6C663A4DEF41EAB04A0F711D4FF55044A93CEAB3FF533BBD77EE95396090C';
wwv_flow_imp.g_varchar2_table(44) := 'BEFB6FFCE8D9317615E02C8F8D044E0A48004ED2D840E0B8402EFF1FDFF2EEDAF77DE887DFFDE0DD4D021FFC07FFB8B87F29212B56A000818B05FADF4102D0FF188A606181D26493B3FF6FFDE04716EED5769B8B65CD5580ED0A888CC03C021280795CD5';
wwv_flow_imp.g_varchar2_table(45) := 'BA51819AB3FF8D86BE6A583557018CCDAA43345CE35B085802B0855114C36202A5B3FF74E495BFF7D379B14C28507315A0666C26EC92AA08742F2001E87E0805B09440CD19662EFF2FD59FD1DAA9B90AE02781A31D156BC5BB8D762500DB1847513422E0';
wwv_flow_imp.g_varchar2_table(46) := 'EC7FBE817015603E5B358F2920011873DC457D8540E912B3B3FF2B502FDCE5E5BFFE2367F7F093C0B33C364E24B0956A24005B194971CC2A5073F9DFD9FFAC43705F79CDCF2B9304DC17F60F01026705240067796C24F08E80B3FF771CD6FEB7E63680FF';
wwv_flow_imp.g_varchar2_table(47) := '8F86B54769EBED6F273E09C076C652243309D49CFDCFD4B46A8F08941E06CC15000F031E81B38AC0818004E000C44702D708B8FC7F8DDA75FBE42A4069CFD2159BD2FEB6133825B0A5F512802D8DA6586611284D261EFE9B85FD6CA5FE32E0591E1B0954';
wwv_flow_imp.g_varchar2_table(48) := '094800AA98141A55A0E6F2BFB3FFE58F8ED26D80F4C86D802858A615D8566D12806D8DA768161670F6BF30F8B3E6721BA07415A074E5E659555E080C2B20011876E8055E236012A9515AA74CE92A401E065CA7675ADDAAC0D6E292006C6D44C53399C096';
wwv_flow_imp.g_varchar2_table(49) := '2EFFFFF9173FBBCBF2F95FFEF9DD7EF9E4CF7D749765FFF98D4F7C6C976532C0992BCA558052136E0394846C1F59400230F2E88BFD2681D225E89B2A9F68E74CE899E03FFD8B3FBBCBF2E53FF89DDD7ED937B1FFFCB95FFF955D962405BFFD0BAF75910C';
wwv_flow_imp.g_varchar2_table(50) := '94C6C0159CFD287BBD5D607B354800B637A6229A48A0347994FE2CED44DDB8AA9A4CFC99C833A16782BFB4925C3ECFBEA923755DBAFF52E5DD06584A5A3B5B1490006C7154C574B340AF97FF73993F937626EF9B119E5590BA5267CB89C0B3AE1E7D711B';
wwv_flow_imp.g_varchar2_table(51) := 'E0288B95170A6CB1B804608BA32AA6D9054A979E67EFC091063241E732FF914D93AC4A22903626A96CA24AF21C40692C4A577226EA8A6A0874272001E86EC874780981D2A4D1DAE5FF4CCC99A0E7B6491B696BEE762EA9DF6D804BB494BD4E609B7B4900';
wwv_flow_imp.g_varchar2_table(52) := 'B639AEA2BA41A0E692714B7FFC27137226E61B42BE68D7B495362FDA69E5C23563BA7217354F60710109C0E2E41A6C5D200FC09DEB63E992F3B97DA7DE96893813F2D4F596EA4B9B69BB546E89ED35B70196E88736B62BB0D5C824005B1D5971CD26D0CA';
wwv_flow_imp.g_varchar2_table(53) := 'E5FF4CC099886B037DF97B3FB8CBF2917FF8D3BB2C3FFE4FFEC52E4BDEFFB5BFFDDA2E4B6D5D2997B6F3D061DEB7BE946EE9B4DE7FFD2330878004600E5575762DD0CB649109B8067A3FE97FFFDFFF47BB2CEF7DE5AFEEB2ECF7CDFB0FFCCD8FEEB22421';
wwv_flow_imp.g_varchar2_table(54) := 'B8241198F3A1C37DFF6A5E3D0750A3A4CC7502DBDD4B02B0DDB115D9150235F78A5BB8FF9FB3FF9AF032F9EF27FD9AF22973692250DB97D43DD792DB00A5BA6BC6B65487ED04B6242001D8D2688AE566815EEEFFD79CFDE74C3E93FFB5284904524769FF';
wwv_flow_imp.g_varchar2_table(55) := '9ABE94EA98627BE9D98CD2D84ED107756C4F60CB114900B63CBA62BB58E0EB6FBD7D769F16EEFFD79C7167E2CE047E36988A8DA92357114A456BFA54AAE3D6EDA5B1298DEDADEDDB9F406F021280DE464C7F6715289D25BEEF433F3C6BFB3595D79C7167';
wwv_flow_imp.g_varchar2_table(56) := 'E2AEA9ABA64CAE22949280277FF8BB3555CD5AA63436A5B19DB5732AEF5460DBDD96006C7B7C457781C0D3C2D97FAAAAB9D79C726B2E39FB9FBAFDEFFD5B7FF76C95F9FF1B58FB170135635333C66703B591C0860424001B1A4CA1DC26503A432CDD63BE';
wwv_flow_imp.g_varchar2_table(57) := 'ADF5BABD6B2EB54F79F6BFEF557E2950BA0AB02FBBE66B0B63B466FCDA9E5660EBB54900B63EC2E29B4CA0748F79B2866EA8688EB3FFDAEE7CF1377EB5B6E86AE57AF989E76A401A1E4A400230D4700BF69C400F0F893D59F15E7BE936C039DBA5B695FE';
wwv_flow_imp.g_varchar2_table(58) := '1EC052FDD0CE1604B61F830460FB632CC24A81D22D80167EFF5F0AE57D7FE5FB4A4586DE5E1AE3A171043F9C800460B82117F03181A7150F001EDB6FE97579D8EE5C9BB9577F6EFB2DDB4A7597FA764BDBB5FB7EEB073F522CDACB58170351605681112A';
wwv_flow_imp.g_varchar2_table(59) := '97008C30CA622C0A94CE0C3D5C56246CA680B16A662874A471010940E303A47B6D08B4F2006069727BF38D3F9E0DAC5477A96FB375ECA0E2D2587910F000CCC7230263AC92008C31CEA22C08F4F000602184D9377FED7F7F69F636A668A0F40781A66843';
wwv_flow_imp.g_varchar2_table(60) := '1D04B6202001D8C2288AE16681D22D805E26953FF96FFFF9668B6B2B289D795F5BEFD4FB95C67AEAF6D4D79FC0283D96008C32D2E2BC49A0E6E1B29B1AA8DC79CD9FB9FDCFCF7CB2B297EB16AB192B0F02AE3B465A6F434002D0C638E8C58A02A5C9A095';
wwv_flow_imp.g_varchar2_table(61) := '7BDB35444FFEE48BBBD2BDFA9A7A0ECBFCE9EF7DEA70D5A3CF2DFD4CB2A7317B0469C5CA02E3342F011867AC457A42A0A74BC239BB2D4D6E73DC06289DFDFFE50FFFC8095DAB091068554002D0EAC8E8573302ADDDDB2EF5275701BEF09FFEC3647E3567';
wwv_flow_imp.g_varchar2_table(62) := 'FFDFFBEA8F4ED6DE1415958C9E7EE3FCFFEDF3147D50479F0223F55A0230D2688BF5A8406FBF00A8B9D49E24A066E23E0AF26065EA289DFDA7784D9F526EA9A5F4D0666F63BE949B76C61290008C35DEA2BD42A034995C51E5CDBBBCFA533F53AC231377';
wwv_flow_imp.g_varchar2_table(63) := '26F062C11305BE70771521759CD8FC7C754D5F9E17F68640D30263754E0230D6788BF688C0D3C2E5E0DC773FB2DBAAAB6ACFB833817FFADFFDABDD2589401E22FCC2DDE49FAB083541D6F6A5A6AEA5CA3C2D8CF952FDD00E81350524006BEA6B9BC00D02';
wwv_flow_imp.g_varchar2_table(64) := '3FFECFFF6DF5DE0F1381240399E4F73BE77D962FDC4DFA593EFB1F3FB6AB9DFC5B3DFB6F3169DB7B7B6D5760B49E4900461B71F1BE2050FA09E00B851BFB9049EED209388940964CF2B9329025EFB364D2CF521B66DAEEF1EC7F1F5FCF63BF8FC12B815B';
wwv_flow_imp.g_varchar2_table(65) := '042400B7E8D977F302A59FDCAD0D90093813F1D2FD489B697BE9762F69AFF5B1BB241665971018AF0D09C078632EE28D096422CE84BC5458692B6D2ED59E76081098474002308FAB5A3B11785A7818ACF47BF256C2CC849C8979EEFEA48DB435773B4BD4';
wwv_flow_imp.g_varchar2_table(66) := '5F1AFB25FAA08D760446EC890460C45117F32605323167829E2BB83C749836E6AA7FEA7A7B49DEA68E5B7D046A052400B552CA11E8402013F46BBFF4A9DD948940EA4A9D79E8B00382EA2EFA6340D55403141C334409C098E32EEA67025B9D046E4D04F2';
wwv_flow_imp.g_varchar2_table(67) := '00DD7EE24F5DCFB8BA7A69F10F387505A8B39B1790006C7E8805788B40EF934826EF9CBD67C9849E25937B96BD4BDEEF975CE6CFF203FFF4DFECB2EFBE8C57025B1618353609C0A8232FEEE10432A167C9E49E25494196BCDF2FB9CC9F65381C01131850';
wwv_flow_imp.g_varchar2_table(68) := '400230E0A00B9900010204F602E3BE4A00C61D7B9113204080C0C002128081075FE8040810185D60E4F82500238FBED877A53F06E37E78BF074969EC4A63DF6FE47A4EA04E400250E7A414010204086C4E60EC802400638FBFE80910204060500109C0A0';
wwv_flow_imp.g_varchar2_table(69) := '032F6C0204088C2E307AFC1280D18F00F113204080C09002128021875DD0040810185D40FC1200C7008133027FFEC5CF9ED96A53CB02C6AEE5D1D1B7160424002D8C823EAC26F0D2B77CF36A6D6B980081F504B4BCDB49001C0504080C2920F91B72D805';
wwv_flow_imp.g_varchar2_table(70) := 'FD404002F000C35B020408101841408C11900044C14280C0E604BEF6FA7FDF5C4C022230A58004604A4D756D4EC024B2B9211510811D8277042400EF38F89700010204080C252001186AB8054B80C05EE02FBDC72F40F61663BD8A762F2001D84B781D52';
wwv_flow_imp.g_varchar2_table(71) := 'C02430E4B00B9A00813B0109C01D82FF089C1278F287BF7B6A93F58D0B18BBC60768A5EE69F65D0109C0BB16DE0D28E0B7E0030EBA900910B8179000DC33F8870081D104247FA38D78E2B53C1490003CD4F09EC081C097FFE0770ED6F8D88B80B1EB65A4';
wwv_flow_imp.g_varchar2_table(72) := 'F4732D0109C05AF2DA6D42E0254F8237310E6B74C2D8AFA1BE6E9B5A7F514002F0A2874F041E09F87F957B44D2FC0A63D6FC10E9600302128006064117D61378FAD6DBEB35AEE5D9046AFE82A3B19F8DBFD18A75EB5040027028E2F3300299005EFFEA9B';
wwv_flow_imp.g_varchar2_table(73) := 'C5786B269362250A342790B1CF31D05CC77488C04202128085A035D39640BEF83301D4F4EA89BF0550C3D465991C034F5D05EA72EC2EEDB4F28F0524008F4DACD9B840BEF0F3C5BFF130870EEFC905495B8E85A79280A18F97518397008C3AF283C69D2F';
wwv_flow_imp.g_varchar2_table(74) := 'FA7CE15F12BE9F935DA2D546D94BC72CC7448E8D367AAF17D30BA8F1988004E0988A759B14C8177CBEE837199CA06E16C8B19163E4E68A5440A0130109402703A59BB709E48B3D5FF0D7D6E26765D7CA2DBFDF2D63956324C7CAF2BDD6E29C02EA3E2E20';
wwv_flow_imp.g_varchar2_table(75) := '0138EE62ED8604F2859E2FF60D85745328FFEF8F7F6FF7F95FFEF9DD6FFFC26BBB4FFEDC47776F7CE26337D5D7DACEB7FE6A23C74A8E99D6E2D21F02530B4800A616555F5302F922CF17FAAD9DBA7552B9B5FD29F7FF2FFFFA9FED728FFCE937DEF91B08';
wwv_flow_imp.g_varchar2_table(76) := '9FFBF55FB94F0492184CD94ECF75E598C9B1D3730CFABE17F07A4A4002704AC6FAEE05F2059E2FF229027972C153E553B437571DE7CEF6FFE8E3FF7EAE66BBAC37C7CE53BF0EE872EC74BA4E400250E7A4546702F9E2CE17786DB7BFEF077EA8B668D7E5';
wwv_flow_imp.g_varchar2_table(77) := '72B67F2A805C1538B5ADA7F54F0AC9DAFB5FF9AEEA70720C3D9504547BB558509F4E0B48004EDBD8D2A940BEB0F3C55DDBFD577FE227772F7DC72B678B6F65723C1BE4463696C6EA7BBEFFD55DC6BC36DC1C4B39A66ACB2B47A0170109402F23A59F5502';
wwv_flow_imp.g_varchar2_table(78) := 'F9A2CE177655E1BB429908BEEDFDAFECB2DC7D3CFBDF2D4F979FADD8C6C904CEDDE2D83792B1CE92B1DFAF2BBDE698CAB1552A677B6B02FA734E4002704EC7B6AE04F2059D2FEADA4E6702C844B02F5FBA34BCA50701F7318FF6FAF0564FC63EC740AD41';
wwv_flow_imp.g_varchar2_table(79) := '8EAD1C63B5E59523D0BA8004A0F511D2BF2A817C31E70BBAAAF05DA17CF16702B87BFBFCBF6F7FF903CFDF1F7BF3A4706FF9D83ED62D2B70E918E518C8B150DBCB1C634F3D1350CBB57A391D382F200138EF636B0702F942CE17736D57F3859F2FFEC3F2';
wwv_flow_imp.g_varchar2_table(80) := '9E033814E9EF73E9FEFFB131CEB19063A236DA1C6B39E66ACB2B47A055010940AB23A35F5502F922CE177255E1BB42F9A2CF17FEDDDB47FF9D5AFFB0A0E7001E6AB4F5BE666C4E8D71D6E7D8A88D28C75C8EBDDAF2CAAD21A0CD928004A024647BB302F9';
wwv_flow_imp.g_varchar2_table(81) := '02CE17716D07F3059F2FFA73E53D07704EA7ED6DA567344A639B6323C7486D9439F6720CD696578E406B021280D646447FAA04F2C59B2FE0AAC27785F2C59E2FF8BBB767FFF31CC0599EA6373E293CA3511ADB04976324C74ADED72C39069F7A26A0866A';
wwv_flow_imp.g_varchar2_table(82) := 'F1321A2C0B4800CA464A3426902FDC7CF1D6762B5FE8F962AF297FEC1EF1C3FD4AF7981F96F57E5981D2D894C676DFDB1C2B3966F69F4BAF3916734C96CAD94EA0350109406B23A23F6705F2459B2FDCB3851E6CCC1779BED01FAC3AFBB6A66CCDBDE6B3';
wwv_flow_imp.g_varchar2_table(83) := '8DD838B940CD98D48CEDBE63299B6367FFB9F49A6332C766A99CED4B0968A746400250A3A44C1302F982CD176DDCA2F25A00001000494441546D67F2059E2FF2DAF2FB72A57BC5FB725EDB11B8F5FEFFB14872ECE4183AB6EDD8BA1C9B39468F6DB38E40';
wwv_flow_imp.g_varchar2_table(84) := '8B0212801647459F8E0AE40BF6E886232BF3C59D2FF0239B6E5EF5C5DFF8D59BEB50C1B20235F7FF8FF528C7508EA563DB8EADBBE4183DB6BF75D308A8A54E400250E7A4D4CA02AF3F79B3BA07F9C2CE1777F50E0705F3B7E20F56BDF0B174AFF985C23E';
wwv_flow_imp.g_varchar2_table(85) := '2C2270EEFFE4E8D60EE458CA31555BCF25C76A6D9DCA11984340023087AA3A2715F8F2D7DEDA3DFDC6DB5575E68B3A5FD855854F14AAD9BFE69EF389EAAD9E58A0662C3EF0A11FBCA9D51C1339B66A2AC9B19A63B6A6AC327308A8B3564002502BA5DC2A';
wwv_flow_imp.g_varchar2_table(86) := '02F922FDCA5D0250D378BEA0F3455D53B654A6F41C80DB0025C1E5B6CF71FFFF58EF736CE5183BB6ED705D8ED91CBB87EB7D26D0928004A0A5D1D0971704F2059A2FD217569EF8902FE67C419FD86CF586054A97FFAFBDFF7F8C2CC7588EB563DB0ED7E5';
wwv_flow_imp.g_varchar2_table(87) := 'D8F550E0A1CAFC9FB5502F2001A8B7527261817C81D634992FE47C31D794AD2D53F31C40CDA5E7DAF694BB4EA0660C6EBDFC7FD8B31C6B39E60ED71FFB9C87022501C764AC6B414002D0C228E8C323819CFD3F5A796445FEEF5DF3857C64D34DAB52A7DB';
wwv_flow_imp.g_varchar2_table(88) := '0037112EB2F35297FF0F83C9F19163EF70FDB1CFB589ECB17DADBB5440F94B042400976829BB884026FF9A2FCD7C014F7D76F730C0D255808765BD5F4760C9CBFF8711E6D8CB3178B8FEF0731E0A7415E050C5E7160424002D8C823E5C2C902FDE7C015F';
wwv_flow_imp.g_varchar2_table(89) := 'BCE3843BE4E7803597A0276C52550F046AECE73E46527FE94A51BA5C93D0A69CE536017B5F262001B8CC4BE999056ACEFEF3859B2FDE99BBB2CB65DEB475AE1DBF0638A733EFB6B52EFF1F46F5E11F7B6D573A4E5C053854F3B9050109400BA3A00FCF05';
wwv_flow_imp.g_varchar2_table(90) := '6ACE9496BC345F6A2B57019E77DE9B4505D6BCFC7F1868E93849F99A633BE52CD70AD8EF520109C0A562CACF2690B3FF52E5B9F49F33F352B925B7D75C8A5EB23F23B4F5C6273E560C7389AB44FB4EE498741560AFE1B5170109402F2335403F6BCE9096';
wwv_flow_imp.g_varchar2_table(91) := 'FC520F79CD17BBDB00916A6B49A2B8748F5C05585AFCC5F67CBA5C400270B9993D6610A8794A7A8D2FF5845AFA62771B204ACB2EA5CBFFCBF6E69DD66A9245CF02BC63E5DF360424006D8CC3F0BDC817630961E9B3FF7D7FF2C5BE7F7FEAD56D805332D3';
wwv_flow_imp.g_varchar2_table(92) := 'AF6FEDF2FFC308F340E0C3CFC7DED75CE93AB69F75E7046CBB464002708D9A7D2617287D29AE75F6BF0FB4747FD76D80BDD4FAAF6B1F2B6BB7BFFE08E8412F0212805E466AF07EBEF41DAFAC2A50731BC055806586A8C5CBFF0F232F1DABB9DA5573CBEB';
wwv_flow_imp.g_varchar2_table(93) := '619DDE9F17B0F53A0109C0756EF69A50A0E6E9FF9ACBF01376E9515535ED977E97FEA8522B2E1668F9F2FF3E981C2BA52B46FBB25E09AC29200158535FDBF7025F7FEBEDFBD753FFB47249B5F4A5DEFA99E929DF9ED6978C5B39564AA6A55B5EA5FD6D7F';
wwv_flow_imp.g_varchar2_table(94) := '28E0FDB50212806BE5EC3799402E894E56D98C15956E03A469B701A230CF5273F63F4FCB97D75A3A567A39E62F8FDC1E3D0948007A1AAD0DF6B5E65EE85A4FFF1F72D75CDAF530E0A1DA749F6BCEFE5B3A564A91D71CFBA53A6CDFED185C2F2001B8DECE';
wwv_flow_imp.g_varchar2_table(95) := '9E130894CE845ABBA45B3AB3CBDF047015608203E3A08A9ECEFEF75D2FDD32DA97F34A602D0109C05AF2DAED52C055807687AD95B3FFBDD0B7BFFC81FDDBA3AFA5E4F7E84E561E08F8788B8004E0163DFB0E29E02AC0F2C35E73F97FF95E699140DF0212';
wwv_flow_imp.g_varchar2_table(96) := '80BEC7AFFBDE977E0150FA4DF51A00B90A506AD7B30025A1FAED3597FF5B3BFB4F74A563B774ECA70ECB79015B6F139000DCE667EF41054ACF26E459804169260FDBD9FFE4A42A24702F2001B867F0CF5A02A5FBA03567DB6BF4BDE68CB3E6CC758DBEF7';
wwv_flow_imp.g_varchar2_table(97) := 'D4668D61CD58F414B3BED60A2877AB8004E05641FB0F2B507ACABB74E63A2CDC0581970C4B57622E686AF2A2A5E4B594FC4EDE211512381090001C80F848A056A0F43060EAA939834D39CB63811A3B67FF8FDD465923CEDB052400B71BAA6150819CE1B9';
wwv_flow_imp.g_varchar2_table(98) := '0A30DFE0F77CF63F9F8A9A094C27200198CE524D030AB80A30CFA03BFB9FC7753BB58A640A0109C0148AEA1856A0F62A80BF0E78D921E2ECFF322FA5095C232001B846CD3E041E08D45C05F077011E8015DED69CFD17AAB079E302C29B464002308DA35A';
wwv_flow_imp.g_varchar2_table(99) := '0616A8B90A90BF0BE02A40F920C9E45F73F6EFE1BFB2A512044A0212809290ED042A045C05A8409AA848E92FEC4DD48C6A9A15D0B1A90424005349AA67680157016E1FFEDAB3FF58DFDE9A1A081090003806084C24F0E11F7BAD589367014E13952EFD67';
wwv_flow_imp.g_varchar2_table(100) := '4F97FEA330F622FAE9042400D359AA89C0AEF497E93C0B70FC20C9D9FFF12DEFAE2DD9BE5BD23B02046A042400354ACA10A814C8196AE98F037DFA177FB6B2B6718A95CEFE631ADB7144447A5CC0DA29052400536AAA8BC09D40CD03813567BC77550DF1';
wwv_flow_imp.g_varchar2_table(101) := '5F8DC5B7BFFC81212C044960490109C092DADA1A42200FA9E58CF55CB039E3F5B3C0778462F1CEBBE3FFE6D2BFB3FFE336A3AD15EFB4021280693DD546E05EA0E62A80070277BB9AB37F93FFFD21E51F02930B48002627552181DD2E570172E67ACE220F';
wwv_flow_imp.g_varchar2_table(102) := '04D64C80E7EAE8795B62AF39FBEF39467D9F52405D530B4800A616551F8167023973752BE019C6C14B6E7F9426FFEC12C3BC5A0810985E400230BDA91A093C17702BE039C50B6F6A6E7F94AEA0BC50A10F9B1710E0F4021280E94DD548E0B9406E0594AE';
wwv_flow_imp.g_varchar2_table(103) := '028C762B2097FE13F373A4236F32F93BFB3F02631581090524001362AA8AC031819AAB00B91C9ECBE2C7F6DFD2BAC498584B3199FC4B42A36D17EF1C0212803954D549E081C0D3FFF3C6834FA7DFD65C163FBD771F5B6A63FCD3D7FF471F01E925818E05';
wwv_flow_imp.g_varchar2_table(104) := '24001D0F9EAEB72F9089EC4B9FFFFDAA8EE6B2782E8F5715EEB050624B8C355D8F59EC6ACA2AB37D0111CE23200198C755AD047699C032915D4291CBE3B94C7EC93E3D944D4C89ED92BEC62E8697ECA32C0102F50212807A2B2509540BFCD17FFDE42E13';
wwv_flow_imp.g_varchar2_table(105) := '58F50E0F0AD65E267FB04BF36FAF8D2986B16C3E401D9C5140D573094800E69255EF9002FFF7CFDED865C2FAB337BE7275FCB94C9ECBE55757D0D88E8925315DDBAD587EE6E3BFB68BEDB575D88F0081C7021280C726D610B84A2013D4E77EEB377799B0';
wwv_flow_imp.g_varchar2_table(106) := 'AEAAE0C14EB95C9E89F3C1AA2EDF2686C43245E763EB96C014927DD5A1B7F3094800E6B355F3400299983241D586FCD2B77C73B16826CEDC3B2F166CB440FA9E18A6EC5E6E09C47ACA3AD54560540109C0A8232FEEC90432216562AAAD3093FF875E7EEF';
wwv_flow_imp.g_varchar2_table(107) := '2EAFA57DAEBD775EAA7789ED9FFEC59F2D3613838F7CCF4BBBEF7ADF7B8A65F705621DF3FD67AF5B1610DB9C0212803975D5BD79814C4499906A03CD4497C93FE5F33EAFE796DC3BFFFC2FFFFCB9224D6EABEDF3DEE2BBEF12801A8F7DB0318FFDFEB357';
wwv_flow_imp.g_varchar2_table(108) := '02042E1790005C6E660F02F70279D82F13D1FD878A7F32C165A2DB177DE93DDF5C75E69B2420F7D2F7FBB5FE9ABEA6CFA57EC6E36199D81CAE7BB8FDF07DEC330687EB7DDE8E8048E6159000CCEBABF60D0AE461BF4C3C973CECF7A1EF7CEF2E13DC2147';
wwv_flow_imp.g_varchar2_table(109) := 'D6D54C7AB9979E89F570FFD63EA78FE96BA95F8939B11F96CBBA6C3B5C7FEA73C6C02F044EE9584FE0BC8004E0BC8FAD045E10C8E49F87FD32F1BCB0E1CC874CFE39DB3F5524935EEE859FDABE5F9F89350FD6ED3FB7F67AEBE4BF8F271E31DB7FAE79CD';
wwv_flow_imp.g_varchar2_table(110) := '98B8255023D553197D9D5B400230B7B0FA3723900926134D6D4099D4F380DBB9C97F5F57ED596F1EAC6B35094882B28FE7DC6B26F873DBB32D66F77615BF9648F92CB9259031CA7B0B010265010940D948090217FF59DF4CFEFB07DC6AF832E1D526012D';
wwv_flow_imp.g_varchar2_table(111) := 'FE32A0FAA1BFBB5B21351EFB3231AC75C93E9280286C6311C5FC021280F98DB5D0B940CE2A33B1D48691092B13576DF97DB99C1967DFFDE753AF79C02E97DB4F6D5F7A7DFA923E95DA4D6C49744AE50EB7D7BAECF7CB5865CCF69FBD1220705C400270DC';
wwv_flow_imp.g_varchar2_table(112) := 'C55A02F70279D82F13CAFD878A7F32C965C2AA287AB448F6CDD583A31B1FACCCE5F64CBC0F56ADF2367D485F4A8D4FE1923A4AEDECB767CC3276FBCF5E7B13D0DF250424004B286BA33B813CEC9709E4D287FD3281DF1A6CEDD5834CBCB9F4BEC6330169';
wwv_flow_imp.g_varchar2_table(113) := '336DA70FA57893D04CE1923A2E490232767E21501A1DDB471690008C3CFA623F2A90C93F0FFB6502395AE0C8CA3CB57ECDE5ED2355DDAF4A7DF76F0AFFE4D27B1E0CCC9978964CCC855DAEDE9CBAB364E24F9B69BBA6B2DA84A6A6AE2401B536FBFA3296';
wwv_flow_imp.g_varchar2_table(114) := '6E09EC35FA78D5CB65042400CB386BA513814C1499306ABB9BB3DBFBA7D5DF53FEDBFEB575A65C92894BCE7673269E2513F3277FEEA3BB534BEA3EB79CDA2FEB537796DA893FED5C1243CAD72CB1B937F70B811A2E65089C1490009CA4B16134814CFEB9';
wwv_flow_imp.g_varchar2_table(115) := '775C1B7726FF29CF6E0FDBCDD9EE1C13E8613B737D4EDF13C35CF5C73E6DD4D69FB1CD18D796576E2D01ED2E252001584A5A3B4D0B6462C80451DBC94C3C99806ACB5F5B2E1368DABA76FFB5F64B9FD3F7B9DB4F1B69ABB69D8C71C6BAB6BC7204B62C20';
wwv_flow_imp.g_varchar2_table(116) := '01D8F2E88AAD4A200FFB6562A82A7C5728134E269EBBB78BFC97B6D2E6228D4DD048FA9A3E4F50555515692B6D5615BE2B94B1CE98DFBDF55F8302BAB49C800460396B2D35269087FD32115CFAB05F269CA543499B974C724BF76FDF5EFA98BEEE3F2FF5';
wwv_flow_imp.g_varchar2_table(117) := '9A36D3766D7B1973BF10A8D5526EAB021280AD8EACB8CE0A64F2CFC37E9908CE167CB6F1FE7EFF77BE779707D09EAD5AFCE5D2496EC90EEE7DD2C725DB7DD856DAF60B8187223DBED7E7250524004B6A6BAB0981DC03CEE45FDB99FBC9EDE57527FF7D5F';
wwv_flow_imp.g_varchar2_table(118) := '33C9E509F89CEDA65FFBF56BBDA60F9974F33CC49AC9D13EFEF4213EE9D77E5DE935B704724C94CAD94E606B021280AD8DA878CE0AE48B3E5FF8670B3DD898893693DB83554DBC4D22907E65B24B1F33E16599BB736923CBFDA47F7745247DC8A43B77BB';
wwv_flow_imp.g_varchar2_table(119) := '97D69F7EC5A576BF1C1339366ACB2B378F805A971590002CEBADB51505F2059F2FFADA2E6402C9445B5B7EAD72E96326BC2C4908CE2DA53E9EDB37DBD246964CFA594AF5ADB93D2E19C3DA3EE4D8C831525B5E3902BD0B48007A1F41FDAF12C8C37EF982';
wwv_flow_imp.g_varchar2_table(120) := 'AF2A7C572813472690BBB7FEEB58206398B1AC0D21C7488E95DAF2CA4D29A0AEA50524004B8B6B6F51813CEC972FF4DA87FDD2B95CDECEC491F796FE0532969724013956FC42A0FF711741594002503652A253814CFE79D82F5FE83521ECEF6DB77E69BB';
wwv_flow_imp.g_varchar2_table(121) := '2616655E14481290C4EEC5B5E73FE5D8714BE0BCD1945BD5B5BC80046079732D2E20902FEE7C81D736753FF937F2A47F6D9F95BB4C20895D9E63C858D7EE995B0239966ACB2B47A0270109404FA3A5AF45819CF5E7927FBEB88B859F15C8E5E13CD8F6EC';
wwv_flow_imp.g_varchar2_table(122) := 'A3978D0B64AC33E6B561E6589204D46A5D5BCE7E6B084800D650D7E6E402FB893F67FDB597FCD3894C04B93C9CF796710432E619FBDA889304E4B9008940AD98723D0848007A18257D7C2490093F4BCEF6B35C3AF1A7C24C009908F2DE329E40C63EC7C0';
wwv_flow_imp.g_varchar2_table(123) := '2591EF13811C734906B2E438BCA40E651F0B58B38E8004601D77AD560AE4ACEBD892093F4BCEF6B35456F7BC581E08CB04F07C8537430AE418B8340908548EB9240359721C1E3B46B32E652D045A159000B43A32FA358B401E00CBE49F07C2666940A5DD';
wwv_flow_imp.g_varchar2_table(124) := '092409C831D15DC737D36181AC252001584B5EBB8B0BDC4FFE9EF45FDCBD87069310E61702D75C0DE8213E7D24704C4002704CC5BAE8F7A0400000083549444154CD09E48B3D4F7F6F2E30014D2A90AB01395626AD546567056C5C4F4002B09EBD961710';
wwv_flow_imp.g_varchar2_table(125) := 'B83FEBFFCEF7EEF2C5BE40739AD880408E95DC1290086C603085705640027096C7C6B9053241CFD146EACD9778CEFA7379778E367AAC332EA7FA6DC27B5726C74C128198647977CB74EFE6AA77BA1E2E519336D6149000ACA9AFEDDD945F8299DCB298F8';
wwv_flow_imp.g_varchar2_table(126) := '4F1F58E7BC33E19DDE73CC2D31C912B72C532AA4DE29EB5317814B052400978A293FA940CEB4AE79F82A13FD7EB99FF0EF2EF3E76C3F4BEA9CB4931BAA2C3687DE718CE186C29C3C944CD6596217AB2403596297E59206533E755CB2CF56CB8A6B5D0109';
wwv_flow_imp.g_varchar2_table(127) := 'C0BAFE5A7F26B0FF72CD176CCD92897EBF6452CBF2AC2A2F15020FBDE3C8AF02ED599158C52F4BECB2D41CB3FB32299F3A9E55E785C06A021280D5E8354C8000819105C4BEB6800460ED11D03E010204081058414002B002BA2609102030BA80F8D71790';
wwv_flow_imp.g_varchar2_table(128) := '00AC3F067A408000010204161790002C4EAE410204088C2E20FE160424002D8C823E102040800081850524000B836B8E000102A30B88BF0D0109401BE3A017040810204060510109C0A2DC1A234080C0E802E26F454002D0CA48E8070102040810585040';
wwv_flow_imp.g_varchar2_table(129) := '02B020B6A608102030BA80F8DB119000B433167A428000010204161390002C46AD210204088C2E20FE960424002D8D86BE102040800081850424000B416B86000102A30B88BF2D0109405BE3A137040810204060110109C022CC1A214080C0E802E26F4D';
wwv_flow_imp.g_varchar2_table(130) := '4002D0DA88E80F010204081058404002B000B22608102030BA80F8DB139000B437267A44800001020466179000CC4EAC010204088C2E20FE160524002D8E8A3E112040800081990524003303AB9E000102A30B88BF4D0109409BE3A25704081020406056';
wwv_flow_imp.g_varchar2_table(131) := '0109C0ACBC2A274080C0E802E26F554002D0EAC8E8170102040810985140023023AEAA09102030BA80F8DB159000B43B367A46800001020466139000CC46AB620204088C2E20FE960524002D8F8EBE1120408000819904240033C1AA96000102A30B88BF';
wwv_flow_imp.g_varchar2_table(132) := '6D010940DBE3A377040810204060160109C02CAC2A254080C0E802E26F5D4002D0FA08E91F0102040810984140023003AA2A09102030BA80F8DB179000B43F467A488000010204261790004C4EAA420204088C2E20FE1E0424003D8C923E122040800081';
wwv_flow_imp.g_varchar2_table(133) := '890524001383AA8E000102A30B88BF0F0109401FE3A497040810204060520109C0A49C2A234080C0E802E2EF454002D0CB48E9270102040810985040023021A6AA08102030BA80F8FB119000F433567A4A8000010204261390004C46A9220204088C2E20';
wwv_flow_imp.g_varchar2_table(134) := 'FE9E0424003D8D96BE122040800081890424001341AA86000102A30B88BF2F0109405FE3A5B7040810204060120109C0248C2A214080C0E802E2EF4D4002D0DB88E92F0102040810984040023001A22A08102030BA80F8FB139000F437667A4C80000102';
wwv_flow_imp.g_varchar2_table(135) := '046E169000DC4CA8020204088C2E20FE1E0524003D8E9A3E1320408000811B0524003702DA9D000102A30B88BF4F0109409FE3A6D70408102040E0260109C04D7C76264080C0E802E2EF554002D0EBC8E9370102040810B841400270039E5D09102030BA';
wwv_flow_imp.g_varchar2_table(136) := '80F8FB159000F43B767A4E8000010204AE1690005C4D67470204088C2E20FE9E0524003D8F9EBE1320408000812B05240057C2D98D000102A30B88BF6F010940DFE3A7F70408102040E02A0109C0556C76224080C0E802E2EF5D4002D0FB08EA3F010204';
wwv_flow_imp.g_varchar2_table(137) := '0810B842400270059A5D08102030BA80F8FB179000F43F8622204080000102170B48002E26B303010204461710FF160424005B1845311020408000810B0524001782294E800081D105C4BF0D0109C036C651140408102040E0220109C0455C0A13204060';
wwv_flow_imp.g_varchar2_table(138) := '7401F16F454002B0959114070102040810B8404002700196A2040810185D40FCDB1190006C672C45428000010204AA052400D5540A122040607401F16F494002B0A5D1140B0102040810A814900054422946800081D105C4BF2D0109C0B6C65334040810';
wwv_flow_imp.g_varchar2_table(139) := '2040A04A400250C5A410010204461710FFD60424005B1B51F11020408000810A010940059222040810185D40FCDB1390006C6F4C454480000102048A021280229102040810185D40FC5B1490006C7154C54480000102040A0212800290CD040810185D40';
wwv_flow_imp.g_varchar2_table(140) := 'FCDB1490006C735C45458000010204CE0A4800CEF2D848800081D105C4BF550109C05647565C0408102040E08C8004E00C8E4D040810185D40FCDB1590006C776C454680000102044E0A48004ED2D840800081D105C4BF650109C09647576C0408102040';
wwv_flow_imp.g_varchar2_table(141) := 'E0848004E0048CD5040810185D40FCDB1690006C7B7C454780000102048E0A48008EB25849800081D105C4BF750109C0D647587C0408102040E0888004E0088A55040810185D40FCDB1790006C7F8C454880000102041E0948001E915841800081D105C4';
wwv_flow_imp.g_varchar2_table(142) := '3F82800460845116230102040810381090001C80F848800081D105C43F868004608C711625010204081078414002F002870F040810185D40FCA308480046196971122040800081070212800718DE122040607401F18F2320011867AC454A80000102049E';
wwv_flow_imp.g_varchar2_table(143) := '0B48009E537843800081D105C43F92800460A4D1162B0102040810782620017806E185000102A30B887F2C0109C058E32D5A0204081020702F2001B867F00F010204461710FF68021280D1465CBC0408102040E04E40027087E03F0204088C2E20FEF104';
wwv_flow_imp.g_varchar2_table(144) := '2400E38DB9880910204080C04E02E020204080C0F00200461490008C38EA622640800081E1052400C31F02000810185D40FC630A4800C61C775113204080C0E0021280C10F00E1132030BA80F8471590008C3AF2E22640800081A1052400430FBFE00910';
wwv_flow_imp.g_varchar2_table(145) := '185D40FCE30A4800C61D7B9113204080C0C002128081075FE804088C2E20FE91052400238FBED80910204060580109C0B0432F700204461710FFD8027F010000FFFF8AC1ACF300000006494441540300F0CEE8003D92BF670000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10328423321739988333)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(10328424656625988334)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_conductor
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(10340962944052142878)
,p_name=>'ES_CONDUCTOR'
,p_static_id=>'es-conductor'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', '     SELECT 1 FROM estudiantes WHERE documento = :APP_USER AND rol = ''CONDUCTOR''')).to_clob
,p_error_message=>unistr('Acceso restringido: esta secci\00F3n es solo para conductores.')
,p_version_scn=>'SH256:GDsCzaNZwvhvMZxUWNfC40b6jHuYqVMYhX3OhM-wd1g'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20261102170504Z')
,p_updated_on=>wwv_flow_imp.dz('20261102170504Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_pasajero
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(10341088635717153334)
,p_name=>'ES_PASAJERO'
,p_static_id=>'es-pasajero'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', '     SELECT 1 FROM estudiantes WHERE documento = :APP_USER AND rol = ''PASAJERO''')).to_clob
,p_error_message=>unistr('Acceso restringido: esta secci\00F3n es solo para pasajeros.')
,p_version_scn=>'SH256:F_DV8KsPnJRVAnGJMskLRiIsAvKwyeztna9EkAcuKvw'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20261102170648Z')
,p_updated_on=>wwv_flow_imp.dz('20261102170648Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(10328433020017988392)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(10328433020017988392)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(10328433778376988394)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(10328433317989988393)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/estudiantes_nombre
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(10351763948758706855)
,p_lov_name=>'ESTUDIANTES.NOMBRE'
,p_static_id=>'estudiantes-nombre'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ESTUDIANTES'
,p_return_column_name=>'DOCUMENTO'
,p_display_column_name=>'NOMBRE'
,p_default_sort_column_name=>'NOMBRE'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:GUd6zkL1agXcdsD8_SUUfV8n7i-3D7BBx1IOsu3LCiE'
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/lovs/programas_nombre
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(10391584318245593438)
,p_lov_name=>'PROGRAMAS.NOMBRE'
,p_static_id=>'programas-nombre'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'PROGRAMAS'
,p_return_column_name=>'ID_PROGRAMA'
,p_display_column_name=>'NOMBRE'
,p_default_sort_column_name=>'NOMBRE'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:hqrvh4WOhNaOqS-GTQbqJyIqtDDuAmJZ1_fo59tY-Wc'
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200256Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/lovs/vehiculos_marca
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(10362416904054964174)
,p_lov_name=>'VEHICULOS.MARCA'
,p_static_id=>'vehiculos-marca'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'VEHICULOS'
,p_return_column_name=>'PLACA'
,p_display_column_name=>'MARCA'
,p_default_sort_column_name=>'MARCA'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:5jM30N5ZEGP7dbrAiefS08hEbYjCaOCAt_K6eddQIKk'
,p_created_on=>wwv_flow_imp.dz('20261102181804Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(10328424929331988336)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(10328419734233988321)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010718Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10407800928194122593)
,p_short_name=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261102213108Z')
,p_updated_on=>wwv_flow_imp.dz('20261102213108Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19498947676710379216)
,p_short_name=>'Calificar pasajero'
,p_static_id=>'calificar-pasajero'
,p_link=>'f?p=&APP_ID.:50:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>50
,p_created_on=>wwv_flow_imp.dz('20261201200158Z')
,p_updated_on=>wwv_flow_imp.dz('20261201200158Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18918966678073981422)
,p_short_name=>unistr('Crear rese\00F1a de conductor')
,p_static_id=>unistr('crear-rese\00F1a-de-conductor')
,p_link=>'f?p=&APP_ID.:40:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>40
,p_created_on=>wwv_flow_imp.dz('20261130213317Z')
,p_updated_on=>wwv_flow_imp.dz('20261130213317Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19553231650532749642)
,p_short_name=>'E3 - Comparativo por universidad'
,p_static_id=>'e3-comparativo-por-universidad'
,p_link=>'f?p=&APP_ID.:52:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>52
,p_created_on=>wwv_flow_imp.dz('20261202004119Z')
,p_updated_on=>wwv_flow_imp.dz('20261202004119Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19554281379621118148)
,p_short_name=>unistr('E3 - Tablero de reputaci\00F3n (conductor)')
,p_static_id=>unistr('e3-tablero-de-reputaci\00F3n-conductor')
,p_link=>'f?p=&APP_ID.:53:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>53
,p_created_on=>wwv_flow_imp.dz('20261202005148Z')
,p_updated_on=>wwv_flow_imp.dz('20261202005148Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19556204032416211130)
,p_short_name=>unistr('E3 - Tablero de reputaci\00F3n (pasajero)')
,p_static_id=>unistr('e3-tablero-de-reputaci\00F3n-pasajero')
,p_link=>'f?p=&APP_ID.:54:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>54
,p_created_on=>wwv_flow_imp.dz('20261202010718Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010718Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10384029537321004903)
,p_short_name=>'Estado del viaje'
,p_static_id=>'estado-del-viaje'
,p_link=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>13
,p_created_on=>wwv_flow_imp.dz('20261102192844Z')
,p_updated_on=>wwv_flow_imp.dz('20261102192844Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10376781377745238372)
,p_short_name=>'Gestionar solicitudes'
,p_static_id=>'gestionar-solicitudes'
,p_link=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>12
,p_created_on=>wwv_flow_imp.dz('20261102190345Z')
,p_updated_on=>wwv_flow_imp.dz('20261102190345Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10391286289709573068)
,p_short_name=>'Historial de viajes'
,p_static_id=>'historial-de-viajes'
,p_link=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>14
,p_created_on=>wwv_flow_imp.dz('20261102195932Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195932Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10328419913047988322)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10402751509808894227)
,p_short_name=>'Mi perfil'
,p_static_id=>'mi-perfil'
,p_link=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>20
,p_created_on=>wwv_flow_imp.dz('20261102205304Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205304Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19220533541306770418)
,p_short_name=>unistr('Mis rese\00F1as')
,p_static_id=>unistr('mis-rese\00F1as')
,p_link=>'f?p=&APP_ID.:42:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>42
,p_created_on=>wwv_flow_imp.dz('20261130234447Z')
,p_updated_on=>wwv_flow_imp.dz('20261130234447Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10411599874493290537)
,p_short_name=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_link=>'f?p=&APP_ID.:22:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>22
,p_created_on=>wwv_flow_imp.dz('20261102215907Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215907Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10362411349598964019)
,p_short_name=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>11
,p_created_on=>wwv_flow_imp.dz('20261102181802Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181802Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10351760774784706709)
,p_short_name=>unistr('Registrar veh\00EDculo')
,p_static_id=>unistr('registrar-veh\00EDculo')
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20261102173509Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173509Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10391581389326593282)
,p_short_name=>'Registro conductor'
,p_static_id=>'registro-conductor'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261102200255Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200255Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19112976191341531848)
,p_short_name=>unistr('Rese\00F1as p\00FAblicas de conductores')
,p_static_id=>unistr('rese\00F1as-p\00FAblicas-de-conductores')
,p_link=>'f?p=&APP_ID.:41:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>41
,p_created_on=>wwv_flow_imp.dz('20261130230501Z')
,p_updated_on=>wwv_flow_imp.dz('20261130230501Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19507293357051669370)
,p_short_name=>unistr('Rese\00F1as recibidas')
,p_static_id=>unistr('rese\00F1as-recibidas')
,p_link=>'f?p=&APP_ID.:51:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>51
,p_created_on=>wwv_flow_imp.dz('20261201205020Z')
,p_updated_on=>wwv_flow_imp.dz('20261201205020Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10427969240613012428)
,p_short_name=>'RFC1 - Solicitudes por localidad'
,p_static_id=>'rfc1-solicitudes-por-localidad'
,p_link=>'f?p=&APP_ID.:32:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>32
,p_created_on=>wwv_flow_imp.dz('20261102235926Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235926Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19215675222157150288)
,p_short_name=>'RFC1 - Top 10 conductores'
,p_static_id=>'rfc1-top-10-conductores'
,p_link=>'f?p=&APP_ID.:45:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>45
,p_created_on=>wwv_flow_imp.dz('20261130235709Z')
,p_updated_on=>wwv_flow_imp.dz('20261130235709Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19222256934596186216)
,p_short_name=>unistr('RFC2 - Evoluci\00F3n de reputaci\00F3n')
,p_static_id=>unistr('rfc2-evoluci\00F3n-de-reputaci\00F3n')
,p_link=>'f?p=&APP_ID.:46:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>46
,p_created_on=>wwv_flow_imp.dz('20261201000308Z')
,p_updated_on=>wwv_flow_imp.dz('20261201000308Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10457624608135944214)
,p_short_name=>'RFC2 - Ingresos por localidad'
,p_static_id=>'rfc2-ingresos-por-localidad'
,p_link=>'f?p=&APP_ID.:33:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>33
,p_created_on=>wwv_flow_imp.dz('20261103023444Z')
,p_updated_on=>wwv_flow_imp.dz('20261103023444Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10461190182361678507)
,p_short_name=>'RFC3 - Viajes por conductor'
,p_static_id=>'rfc3-viajes-por-conductor'
,p_link=>'f?p=&APP_ID.:34:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>34
,p_created_on=>wwv_flow_imp.dz('20261103025420Z')
,p_updated_on=>wwv_flow_imp.dz('20261103025420Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10410523204708211951)
,p_short_name=>'Solicitar cupo'
,p_static_id=>'solicitar-cupo'
,p_link=>'f?p=&APP_ID.:21:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>21
,p_created_on=>wwv_flow_imp.dz('20261102214601Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214601Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10395916396582706958)
,p_short_name=>'Tablero del conductor - RFA1'
,p_static_id=>'tablero-del-conductor-rfa1'
,p_link=>'f?p=&APP_ID.:30:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>30
,p_created_on=>wwv_flow_imp.dz('20261102202151Z')
,p_updated_on=>wwv_flow_imp.dz('20261102202151Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10429038054634453293)
,p_short_name=>'Tablero del pasajero - RFA2'
,p_static_id=>'tablero-del-pasajero-rfa2'
,p_link=>'f?p=&APP_ID.:31:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>31
,p_created_on=>wwv_flow_imp.dz('20261102233008Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233008Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(10328420671535988323)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:_ZA2OCAT0oe8zXeYXS4pqku9eJXOHXBko77-CJUyv6E'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(10328419098971988319)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(10328419316304988320)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authentications/wa_login
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(10330321111613382449)
,p_name=>'WA_LOGIN'
,p_static_id=>'wa-login'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'authentication_function', 'wa_autenticar',
  'enable_legacy_attributes', 'N')).to_clob
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:g3qNS8XJtitb9wi6mnvcoIP8qFYUNMPpuPXU0MZd-Do'
,p_created_on=>wwv_flow_imp.dz('20261102164106Z')
,p_updated_on=>wwv_flow_imp.dz('20261102164422Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102163918Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Wheels Alpes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10328432447402988389)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Registro conductor'
,p_alias=>'REGISTRO-CONDUCTOR'
,p_step_title=>'Registro conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261102200254Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102202651Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10391580838378593252)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102200255Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200255Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10391581907322593434)
,p_plug_name=>'Registro conductor'
,p_static_id=>'registro-conductor'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ESTUDIANTES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200256Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10391588164394593442)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200256Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10391589497316593443)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P2_DOCUMENTO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200256Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10391589874937593443)
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102202651Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10391583035183593436)
,p_name=>'P2_APELLIDOS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_item_source_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_prompt=>'Apellidos'
,p_source=>'APELLIDOS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200256Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10391583836771593437)
,p_name=>'P2_CELULAR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_item_source_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_prompt=>'Celular'
,p_source=>'CELULAR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>15
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200256Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10391584939321593439)
,p_name=>'P2_CONTRASENA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_item_source_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_prompt=>unistr('Contrase\00F1a')
,p_source=>'CONTRASENA'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>32
,p_cMaxlength=>64
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200803Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10391583459441593437)
,p_name=>'P2_CORREO_INSTITUCIONAL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_item_source_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_prompt=>'Correo Institucional'
,p_source=>'CORREO_INSTITUCIONAL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200256Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10391582246201593435)
,p_name=>'P2_DOCUMENTO'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_item_source_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_prompt=>'Documento de identidad'
,p_source=>'DOCUMENTO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200803Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10391584288245593438)
,p_name=>'P2_ID_PROGRAMA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_item_source_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_prompt=>'Universidad y programa'
,p_source=>'ID_PROGRAMA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  SELECT u.nombre || '' - '' || p.nombre AS d, p.id_programa AS r',
'  FROM programas p',
'  JOIN universidades u ON u.id_universidad = p.id_universidad',
'  ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200803Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10391582652349593436)
,p_name=>'P2_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_item_source_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200256Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10391585365873593440)
,p_name=>'P2_ROL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_item_source_plug_id=>wwv_flow_imp.id(10391581907322593434)
,p_item_default=>'CONDUCTOR'
,p_source=>'ROL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200803Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10391590287396593444)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(10391581907322593434)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Registro conductor'
,p_static_id=>'initialize-form-registro-conductor'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>10391590287396593444
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200256Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10391590619144593445)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Process form Registro conductor'
,p_static_id=>'process-form-registro-conductor'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     wa_logica.registrar_estudiante(',
'       :P2_DOCUMENTO, :P2_NOMBRE, :P2_APELLIDOS,',
'       :P2_CORREO_INSTITUCIONAL, :P2_CELULAR, :P2_ID_PROGRAMA,',
'       :P2_CONTRASENA, ''CONDUCTOR'');'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10391589497316593443)
,p_process_success_message=>unistr('Registro exitoso. Ya puede iniciar sesi\00F3n con su documento.')
,p_internal_uid=>10391590619144593445
,p_created_on=>wwv_flow_imp.dz('20261102200256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102202651Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Registro Pasajero'
,p_alias=>'REGISTRO-PASAJERO'
,p_step_title=>'Registro Pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261102203739Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102204428Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(20793046441921395192)
,p_plug_name=>'Registro conductor'
,p_static_id=>'registro-conductor'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ESTUDIANTES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10401493355088801803)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10401493706151801809)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P3_DOCUMENTO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10401500354649801821)
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20793077181763395245)
,p_name=>'P3_APELLIDOS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_item_source_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_prompt=>'Apellidos'
,p_source=>'APELLIDOS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20793077983351395246)
,p_name=>'P3_CELULAR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_item_source_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_prompt=>'Celular'
,p_source=>'CELULAR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>15
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20793079085901395248)
,p_name=>'P3_CONTRASENA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_item_source_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_prompt=>unistr('Contrase\00F1a')
,p_source=>'CONTRASENA'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>32
,p_cMaxlength=>64
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20793077606021395246)
,p_name=>'P3_CORREO_INSTITUCIONAL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_item_source_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_prompt=>'Correo Institucional'
,p_source=>'CORREO_INSTITUCIONAL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20793076392781395244)
,p_name=>'P3_DOCUMENTO'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_item_source_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_prompt=>'Documento de identidad'
,p_source=>'DOCUMENTO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20793078434825395247)
,p_name=>'P3_ID_PROGRAMA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_item_source_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_prompt=>'Universidad y programa'
,p_source=>'ID_PROGRAMA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  SELECT u.nombre || '' - '' || p.nombre AS d, p.id_programa AS r',
'  FROM programas p',
'  JOIN universidades u ON u.id_universidad = p.id_universidad',
'  ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20793076798929395245)
,p_name=>'P3_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_item_source_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(20793079512453395249)
,p_name=>'P3_ROL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_item_source_plug_id=>wwv_flow_imp.id(20793046441921395192)
,p_item_default=>'PASAJERO'
,p_source=>'ROL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102204428Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10401499017409801819)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(20793046441921395192)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Registro conductor'
,p_static_id=>'initialize-form-registro-conductor'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>10401499017409801819
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102203740Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10401499867246801820)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Process form Registro conductor'
,p_static_id=>'process-form-registro-conductor'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  wa_logica.registrar_estudiante(',
'    :P3_DOCUMENTO, :P3_NOMBRE, :P3_APELLIDOS,',
'    :P3_CORREO_INSTITUCIONAL, :P3_CELULAR, :P3_ID_PROGRAMA,',
'    :P3_CONTRASENA, ''PASAJERO'');'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10401493706151801809)
,p_process_success_message=>unistr('Registro exitoso. Ya puede iniciar sesi\00F3n con su documento.')
,p_internal_uid=>10401499867246801820
,p_created_on=>wwv_flow_imp.dz('20261102203740Z')
,p_updated_on=>wwv_flow_imp.dz('20261102204428Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Buscar viajes'
,p_alias=>'BUSCAR-VIAJES'
,p_step_title=>'Buscar viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261102213107Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10407800420838122546)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102213108Z')
,p_updated_on=>wwv_flow_imp.dz('20261102213108Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10387712139869096805)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102213759Z')
,p_updated_on=>wwv_flow_imp.dz('20261102213759Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(10387712560885096809)
,p_name=>'Viajes disponibles'
,p_static_id=>'viajes-disponibles'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT vi.id_viaje AS "Viaje",',
'            TO_CHAR(vi.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') AS "Salida",',
'            e.nombre || '' '' || e.apellidos AS "Conductor",',
unistr('            ve.marca || '' '' || ve.modelo || '' '' || ve.color || '' ('' || ve.placa || '')'' AS "Veh\00EDculo",'),
'            vi.punto_origen AS "Origen",',
'            vi.ruta_general AS "Ruta",',
'            (SELECT LISTAGG(p2.punto_recogida || '' ('' || l2.nombre || '')'', '', '')',
'                    WITHIN GROUP (ORDER BY p2.orden_parada)',
'               FROM paradas p2',
'               JOIN localidades l2 ON l2.id_localidad = p2.id_localidad',
'              WHERE p2.id_viaje = vi.id_viaje) AS "Puntos de recogida",',
'            vi.tarifa AS "Costo",',
'            vi.cupos_disponibles AS "Cupos"',
'     FROM viajes vi',
'     JOIN vehiculos ve  ON ve.placa = vi.placa',
'     JOIN estudiantes e ON e.documento = ve.documento',
'     WHERE vi.estado = ''programado''',
'       AND vi.cupos_disponibles > 0',
'       AND vi.fecha_hora_salida > wa_logica.ahora',
'       AND (:P4_FECHA IS NULL',
'            OR TRUNC(vi.fecha_hora_salida) = TO_DATE(:P4_FECHA, ''DD/MM/YYYY''))',
'       AND (:P4_LOCALIDAD IS NULL',
'            OR EXISTS (SELECT 1 FROM paradas p',
'                        WHERE p.id_viaje = vi.id_viaje',
'                          AND p.id_localidad = :P4_LOCALIDAD))',
'     ORDER BY vi.fecha_hora_salida'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P4_FECHA,P4_LOCALIDAD'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387712855627096812)
,p_query_column_id=>3
,p_column_alias=>'Conductor'
,p_column_display_sequence=>30
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387713319687096817)
,p_query_column_id=>8
,p_column_alias=>'Costo'
,p_column_display_sequence=>80
,p_column_heading=>'Costo'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387713463025096818)
,p_query_column_id=>9
,p_column_alias=>'Cupos'
,p_column_display_sequence=>90
,p_column_heading=>'Cupos'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387713074141096814)
,p_query_column_id=>5
,p_column_alias=>'Origen'
,p_column_display_sequence=>50
,p_column_heading=>'Origen'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387713289119096816)
,p_query_column_id=>7
,p_column_alias=>'Puntos de recogida'
,p_column_display_sequence=>70
,p_column_heading=>'Puntos De Recogida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387713180334096815)
,p_query_column_id=>6
,p_column_alias=>'Ruta'
,p_column_display_sequence=>60
,p_column_heading=>'Ruta'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387712704562096811)
,p_query_column_id=>2
,p_column_alias=>'Salida'
,p_column_display_sequence=>20
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387712968589096813)
,p_query_column_id=>4
,p_column_alias=>unistr('Veh\00EDculo')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Veh\00EDculo')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387712605828096810)
,p_query_column_id=>1
,p_column_alias=>'Viaje'
,p_column_display_sequence=>10
,p_column_heading=>'Viaje'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10387712413675096808)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10387712139869096805)
,p_button_name=>'Buscar'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102213759Z')
,p_updated_on=>wwv_flow_imp.dz('20261102213759Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10387713573487096819)
,p_branch_action=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261102214029Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214029Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10387712272159096806)
,p_name=>'P4_FECHA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10387712139869096805)
,p_prompt=>'Fecha'
,p_format_mask=>'DD/MM/YYYY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102213759Z')
,p_updated_on=>wwv_flow_imp.dz('20261102213759Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10387712315142096807)
,p_name=>'P4_LOCALIDAD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10387712139869096805)
,p_prompt=>'Zona de recogida'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'     SELECT nombre AS d, id_localidad AS r FROM localidades ORDER BY 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Todas -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102213759Z')
,p_updated_on=>wwv_flow_imp.dz('20261102213759Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>unistr('Registrar veh\00EDculo')
,p_alias=>unistr('REGISTRAR-VEH\00CDCULO')
,p_step_title=>unistr('Registrar veh\00EDculo')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10340962944052142878)
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261102173509Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102180721Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10351759730422706677)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102173509Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173509Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(10355491498529458901)
,p_name=>unistr('Mis veh\00EDculos')
,p_static_id=>unistr('mis-veh\00EDculos')
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT placa, marca, modelo, anio, color, numero_cupos',
'     FROM vehiculos',
'     WHERE documento = :APP_USER',
'     ORDER BY placa'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102175842Z')
,p_updated_on=>wwv_flow_imp.dz('20261102175842Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355491834369458905)
,p_query_column_id=>4
,p_column_alias=>'ANIO'
,p_column_display_sequence=>40
,p_column_heading=>'Anio'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102175842Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355491970665458906)
,p_query_column_id=>5
,p_column_alias=>'COLOR'
,p_column_display_sequence=>50
,p_column_heading=>'Color'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102175842Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355491653408458903)
,p_query_column_id=>2
,p_column_alias=>'MARCA'
,p_column_display_sequence=>20
,p_column_heading=>'Marca'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102175842Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355491737386458904)
,p_query_column_id=>3
,p_column_alias=>'MODELO'
,p_column_display_sequence=>30
,p_column_heading=>'Modelo'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102175842Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355492097046458907)
,p_query_column_id=>6
,p_column_alias=>'NUMERO_CUPOS'
,p_column_display_sequence=>60
,p_column_heading=>'Numero Cupos'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102175842Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355491545391458902)
,p_query_column_id=>1
,p_column_alias=>'PLACA'
,p_column_display_sequence=>10
,p_column_heading=>'Placa'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102175842Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10351761172364706851)
,p_plug_name=>unistr('Registrar veh\00EDculo')
,p_static_id=>unistr('registrar-veh\00EDculo')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'VEHICULOS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10351766612695706857)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10351767941908706858)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P10_PLACA'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10351768320306706859)
,p_branch_action=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:10::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102180721Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10351762642662706854)
,p_name=>'P10_ANIO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_item_source_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_prompt=>'Anio'
,p_source=>'ANIO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10351763079907706854)
,p_name=>'P10_COLOR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_item_source_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_prompt=>'Color'
,p_source=>'COLOR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10351763803276706855)
,p_name=>'P10_DOCUMENTO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_item_source_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_item_default=>'APP_USER'
,p_item_default_type=>'ITEM'
,p_source=>'DOCUMENTO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102174255Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10351761833624706853)
,p_name=>'P10_MARCA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_item_source_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_prompt=>'Marca'
,p_source=>'MARCA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10351762217145706853)
,p_name=>'P10_MODELO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_item_source_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_prompt=>'Modelo'
,p_source=>'MODELO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10351763465725706854)
,p_name=>'P10_NUMERO_CUPOS'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_item_source_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_prompt=>'Numero Cupos'
,p_source=>'NUMERO_CUPOS'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10351761425531706852)
,p_name=>'P10_PLACA'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_item_source_plug_id=>wwv_flow_imp.id(10351761172364706851)
,p_prompt=>'Placa'
,p_source=>'PLACA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'text_case', 'UPPER',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102175842Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10351768723303706859)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(10351761172364706851)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>unistr('Initialize form Registrar veh\00EDculo')
,p_static_id=>unistr('initialize-form-registrar-veh\00EDculo')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>10351768723303706859
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10351769114560706860)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(10351761172364706851)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>unistr('Process form Registrar veh\00EDculo')
,p_static_id=>unistr('process-form-registrar-veh\00EDculo')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10351769114560706860
,p_created_on=>wwv_flow_imp.dz('20261102173510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102173510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Publicar viaje'
,p_alias=>'PUBLICAR-VIAJE'
,p_step_title=>'Publicar viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10340962944052142878)
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261102181802Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10362410730462963985)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102181802Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181802Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10355492240101458909)
,p_plug_name=>'Paradas del viaje'
,p_static_id=>'paradas-del-viaje'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PARADAS'
,p_query_where=>'id_viaje = :P11_ID_VIAJE'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_ajax_items_to_submit=>'P11_ID_VIAJE'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P11_ID_VIAJE'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(10355493162140458918)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(10355493244659458919)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(10355492759898458914)
,p_name=>'DISTANCIA_RECORRIDA_KM'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DISTANCIA_RECORRIDA_KM'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Distancia Recorrida Km'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(10355492810566458915)
,p_name=>'DURACION_RECORRIDA_MIN'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DURACION_RECORRIDA_MIN'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Duracion Recorrida Min'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>70
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(10355493088506458917)
,p_name=>'ID_LOCALIDAD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_LOCALIDAD'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Localidad'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SQL_QUERY'
,p_lov_source=>'    SELECT nombre AS d, id_localidad AS r FROM localidades ORDER BY 1'
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(10355492438705458911)
,p_name=>'ID_PARADA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_PARADA'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(10355492975288458916)
,p_name=>'ID_VIAJE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_VIAJE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Id Viaje'
,p_display_sequence=>80
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_default_type=>'ITEM'
,p_default_expression=>'P11_ID_VIAJE'
,p_duplicate_value=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(10355492691378458913)
,p_name=>'ORDEN_PARADA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ORDEN_PARADA'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Orden Parada'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>50
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(10355492523011458912)
,p_name=>'PUNTO_RECOGIDA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PUNTO_RECOGIDA'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Punto Recogida'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(10355492361218458910)
,p_internal_uid=>10355492361218458910
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(10373868386513186856)
,p_interactive_grid_id=>wwv_flow_imp.id(10355492361218458910)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(10373868476051186856)
,p_report_id=>wwv_flow_imp.id(10373868386513186856)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(10373868971971186858)
,p_view_id=>wwv_flow_imp.id(10373868476051186856)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(10355492438705458911)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(10373869803637186860)
,p_view_id=>wwv_flow_imp.id(10373868476051186856)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(10355492523011458912)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(10373870779307186862)
,p_view_id=>wwv_flow_imp.id(10373868476051186856)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(10355492691378458913)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(10373871616051186863)
,p_view_id=>wwv_flow_imp.id(10373868476051186856)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(10355492759898458914)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(10373872545650186865)
,p_view_id=>wwv_flow_imp.id(10373868476051186856)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(10355492810566458915)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(10373873413676186867)
,p_view_id=>wwv_flow_imp.id(10373868476051186856)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(10355492975288458916)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(10373874303762186869)
,p_view_id=>wwv_flow_imp.id(10373868476051186856)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(10355493088506458917)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(10373875239617186871)
,p_view_id=>wwv_flow_imp.id(10373868476051186856)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(10355493162140458918)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10362412681643964168)
,p_plug_name=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'VIAJES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181803Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10362420530662964178)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261102181804Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10362421864440964180)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P11_ID_VIAJE'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261102181804Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10362421404389964179)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P11_ID_VIAJE'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261102181804Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10362422276301964180)
,p_branch_action=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.::P11_ID_VIAJE:&P11_ID_VIAJE.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261102181804Z')
,p_updated_on=>wwv_flow_imp.dz('20261102183951Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362414902228964172)
,p_name=>'P11_CUPOS_DISPONIBLES'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_prompt=>'Cupos Disponibles'
,p_source=>'CUPOS_DISPONIBLES'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362416141248964173)
,p_name=>'P11_DISTANCIA_KM'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_prompt=>'Distancia Km'
,p_source=>'DISTANCIA_KM'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362416508335964174)
,p_name=>'P11_DURACION_MINUTOS'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_prompt=>'Duracion Minutos'
,p_source=>'DURACION_MINUTOS'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181804Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362415780030964173)
,p_name=>'P11_ESTADO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_default=>'programado'
,p_source=>'ESTADO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102184505Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362413322354964170)
,p_name=>'P11_FECHA_HORA_SALIDA'
,p_source_data_type=>'TIMESTAMP'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_prompt=>'Fecha Hora Salida'
,p_format_mask=>'DD/MM/YYYY HH24:MI'
,p_source=>'FECHA_HORA_SALIDA'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'Y',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102184505Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362412964451964169)
,p_name=>'P11_ID_VIAJE'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_source=>'ID_VIAJE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362416835323964174)
,p_name=>'P11_PLACA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_prompt=>unistr('Veh\00EDculo')
,p_source=>'PLACA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT placa || '' - '' || marca || '' '' || modelo AS d, placa AS r',
'    FROM vehiculos',
'    WHERE documento = :APP_USER',
'    ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181804Z')
,p_updated_on=>wwv_flow_imp.dz('20261102184505Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362414166442964171)
,p_name=>'P11_PUNTO_ORIGEN'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_prompt=>'Punto Origen'
,p_source=>'PUNTO_ORIGEN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>200
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362414537817964172)
,p_name=>'P11_RUTA_GENERAL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_prompt=>'Ruta General'
,p_source=>'RUTA_GENERAL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>300
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10362415308291964172)
,p_name=>'P11_TARIFA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_item_source_plug_id=>wwv_flow_imp.id(10362412681643964168)
,p_prompt=>'Tarifa'
,p_source=>'TARIFA'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(10355492102402458908)
,p_validation_name=>unistr('Cupos y fecha v\00E1lidos')
,p_static_id=>unistr('cupos-y-fecha-v\00E1lidos')
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     DECLARE',
'       v_max NUMBER;',
'     BEGIN',
'       SELECT numero_cupos INTO v_max FROM vehiculos WHERE placa = :P11_PLACA;',
'       IF TO_NUMBER(:P11_CUPOS_DISPONIBLES) > v_max THEN',
unistr('         RETURN ''Los cupos del viaje no pueden superar los del veh\00EDculo ('' || v_max || '').'';'),
'       END IF;',
'       IF TO_TIMESTAMP(:P11_FECHA_HORA_SALIDA, ''DD/MM/YYYY HH24:MI'') <= wa_logica.ahora THEN',
'         RETURN ''La fecha y hora de salida debe ser futura.'';',
'       END IF;',
'       RETURN NULL;',
'     EXCEPTION',
'       WHEN NO_DATA_FOUND THEN',
unistr('         RETURN ''Debe escoger uno de sus veh\00EDculos.'';'),
'     END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_when_button_pressed=>wwv_flow_imp.id(10362421864440964180)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261102184844Z')
,p_updated_on=>wwv_flow_imp.dz('20261102184844Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(10362413770101964171)
,p_validation_name=>'P11_FECHA_HORA_SALIDA must be timestamp'
,p_static_id=>'p11-fecha-hora-salida-must-be-timestamp'
,p_validation_sequence=>10
,p_validation=>'P11_FECHA_HORA_SALIDA'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(10362413322354964170)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261102181803Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181803Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10362422664841964181)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(10362412681643964168)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Publicar viaje'
,p_static_id=>'initialize-form-publicar-viaje'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>10362422664841964181
,p_created_on=>wwv_flow_imp.dz('20261102181804Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10355493345711458920)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(10355492240101458909)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Paradas del viaje - Save Interactive Grid Data'
,p_static_id=>'paradas-del-viaje-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10355493345711458920
,p_created_on=>wwv_flow_imp.dz('20261102185510Z')
,p_updated_on=>wwv_flow_imp.dz('20261102185510Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10362423072730964181)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(10362412681643964168)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Publicar viaje'
,p_static_id=>'process-form-publicar-viaje'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10362423072730964181
,p_created_on=>wwv_flow_imp.dz('20261102181804Z')
,p_updated_on=>wwv_flow_imp.dz('20261102181804Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00012
begin
wwv_flow_imp_page.create_page(
 p_id=>12
,p_name=>'Gestionar solicitudes'
,p_alias=>'GESTIONAR-SOLICITUDES'
,p_step_title=>'Gestionar solicitudes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10340962944052142878)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261102190345Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102192540Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10376780731867238337)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102190345Z')
,p_updated_on=>wwv_flow_imp.dz('20261102190345Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10355494323678458930)
,p_plug_name=>'Responder solicitud'
,p_static_id=>'responder-solicitud'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102191433Z')
,p_updated_on=>wwv_flow_imp.dz('20261102191433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(10355493450998458921)
,p_name=>'Solicitudes de mis viajes'
,p_static_id=>'solicitudes-de-mis-viajes'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT s.id_solicitud AS "Solicitud",',
'            vi.id_viaje    AS "Viaje",',
'            TO_CHAR(vi.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') AS "Salida",',
'            e.nombre || '' '' || e.apellidos AS "Pasajero",',
'            p.punto_recogida AS "Punto de recogida",',
'            l.nombre         AS "Localidad",',
'            s.estado         AS "Estado",',
'            vi.cupos_disponibles AS "Cupos libres"',
'     FROM solicitudes s',
'     JOIN paradas p     ON p.id_parada = s.id_parada',
'     JOIN viajes vi     ON vi.id_viaje = p.id_viaje',
'     JOIN vehiculos ve  ON ve.placa = vi.placa',
'     JOIN estudiantes e ON e.documento = s.documento',
'     JOIN localidades l ON l.id_localidad = p.id_localidad',
'     WHERE ve.documento = :APP_USER',
'     ORDER BY CASE s.estado WHEN ''pendiente'' THEN 0 ELSE 1 END,',
'              vi.fecha_hora_salida DESC'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102190549Z')
,p_updated_on=>wwv_flow_imp.dz('20261102190549Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355494253711458929)
,p_query_column_id=>8
,p_column_alias=>'Cupos libres'
,p_column_display_sequence=>80
,p_column_heading=>'Cupos Libres'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102190549Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355494158599458928)
,p_query_column_id=>7
,p_column_alias=>'Estado'
,p_column_display_sequence=>70
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102190549Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355494045469458927)
,p_query_column_id=>6
,p_column_alias=>'Localidad'
,p_column_display_sequence=>60
,p_column_heading=>'Localidad'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102190549Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355493888164458925)
,p_query_column_id=>4
,p_column_alias=>'Pasajero'
,p_column_display_sequence=>40
,p_column_heading=>'Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102190549Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355493981071458926)
,p_query_column_id=>5
,p_column_alias=>'Punto de recogida'
,p_column_display_sequence=>50
,p_column_heading=>'Punto De Recogida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102190549Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355493748203458924)
,p_query_column_id=>3
,p_column_alias=>'Salida'
,p_column_display_sequence=>30
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102190549Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355493590354458922)
,p_query_column_id=>1
,p_column_alias=>'Solicitud'
,p_column_display_sequence=>10
,p_column_heading=>'Solicitud'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102190549Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355493636417458923)
,p_query_column_id=>2
,p_column_alias=>'Viaje'
,p_column_display_sequence=>20
,p_column_heading=>'Viaje'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102190549Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10355494831409458935)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10355494323678458930)
,p_button_name=>'ACEPTAR'
,p_static_id=>'aceptar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Aceptar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102192309Z')
,p_updated_on=>wwv_flow_imp.dz('20261102192309Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10355494576624458932)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(10355494323678458930)
,p_button_name=>'RECHAZAR'
,p_static_id=>'rechazar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Rechazar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102191625Z')
,p_updated_on=>wwv_flow_imp.dz('20261102191625Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10355494713008458934)
,p_branch_action=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.:12::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261102191953Z')
,p_updated_on=>wwv_flow_imp.dz('20261102191953Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10355494466821458931)
,p_name=>'P12_ID_SOLICITUD'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10355494323678458930)
,p_prompt=>'Solicitud pendiente'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  SELECT ''Solicitud '' || s.id_solicitud || '' - Viaje '' || vi.id_viaje || '' - '' ||',
'         e.nombre || '' '' || e.apellidos || '' ('' || p.punto_recogida || '')'' AS d,',
'         s.id_solicitud AS r',
'  FROM solicitudes s',
'  JOIN paradas p     ON p.id_parada = s.id_parada',
'  JOIN viajes vi     ON vi.id_viaje = p.id_viaje',
'  JOIN vehiculos ve  ON ve.placa = vi.placa',
'  JOIN estudiantes e ON e.documento = s.documento',
'  WHERE ve.documento = :APP_USER',
'    AND s.estado = ''pendiente''',
'  ORDER BY s.id_solicitud'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione una solicitud -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102191433Z')
,p_updated_on=>wwv_flow_imp.dz('20261102191625Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10355494980642458936)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Aceptar solicitud'
,p_static_id=>'aceptar-solicitud'
,p_process_sql_clob=>'     wa_logica.aceptar_solicitud(:P12_ID_SOLICITUD, :APP_USER);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10355494831409458935)
,p_process_success_message=>unistr('Solicitud aceptada. Se descont\00F3 un cupo del viaje.')
,p_internal_uid=>10355494980642458936
,p_created_on=>wwv_flow_imp.dz('20261102192540Z')
,p_updated_on=>wwv_flow_imp.dz('20261102192540Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10355494668234458933)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Rechazar solicitud'
,p_static_id=>'rechazar-solicitud'
,p_process_sql_clob=>'     wa_logica.rechazar_solicitud(:P12_ID_SOLICITUD, :APP_USER);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10355494576624458932)
,p_process_success_message=>'Solicitud rechazada.'
,p_internal_uid=>10355494668234458933
,p_created_on=>wwv_flow_imp.dz('20261102191953Z')
,p_updated_on=>wwv_flow_imp.dz('20261102191953Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00013
begin
wwv_flow_imp_page.create_page(
 p_id=>13
,p_name=>'Estado del viaje'
,p_alias=>'ESTADO-DEL-VIAJE'
,p_step_title=>'Estado del viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10340962944052142878)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261102192844Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102194833Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10384028991247004871)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102192844Z')
,p_updated_on=>wwv_flow_imp.dz('20261102192844Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10355495765800458944)
,p_plug_name=>'Cambiar estado'
,p_static_id=>'cambiar-estado'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102193735Z')
,p_updated_on=>wwv_flow_imp.dz('20261102193735Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(10355495001576458937)
,p_name=>'Mis viajes'
,p_static_id=>'mis-viajes'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT vi.id_viaje AS "Viaje",',
'            TO_CHAR(vi.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') AS "Salida",',
'            vi.punto_origen AS "Origen",',
unistr('            vi.placa AS "Veh\00EDculo",'),
'            vi.cupos_disponibles AS "Cupos libres",',
'            vi.estado AS "Estado"',
'     FROM viajes vi',
'     JOIN vehiculos ve ON ve.placa = vi.placa',
'     WHERE ve.documento = :APP_USER',
'     ORDER BY vi.fecha_hora_salida DESC'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102192953Z')
,p_updated_on=>wwv_flow_imp.dz('20261102192953Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355495576027458942)
,p_query_column_id=>5
,p_column_alias=>'Cupos libres'
,p_column_display_sequence=>50
,p_column_heading=>'Cupos Libres'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102192953Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355495651886458943)
,p_query_column_id=>6
,p_column_alias=>'Estado'
,p_column_display_sequence=>60
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102192953Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355495351670458940)
,p_query_column_id=>3
,p_column_alias=>'Origen'
,p_column_display_sequence=>30
,p_column_heading=>'Origen'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102192953Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355495224671458939)
,p_query_column_id=>2
,p_column_alias=>'Salida'
,p_column_display_sequence=>20
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102192953Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355495417996458941)
,p_query_column_id=>4
,p_column_alias=>unistr('Veh\00EDculo')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Veh\00EDculo')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102192953Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10355495140846458938)
,p_query_column_id=>1
,p_column_alias=>'Viaje'
,p_column_display_sequence=>10
,p_column_heading=>'Viaje'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102192953Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10355496001631458947)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10355495765800458944)
,p_button_name=>'CAMBIAR'
,p_static_id=>'cambiar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cambiar estado'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102193735Z')
,p_updated_on=>wwv_flow_imp.dz('20261102193735Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10387711932500096803)
,p_branch_action=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.:13::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261102194833Z')
,p_updated_on=>wwv_flow_imp.dz('20261102194833Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10355495878756458945)
,p_name=>'P13_ID_VIAJE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10355495765800458944)
,p_prompt=>'Viaje'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT ''Viaje '' || vi.id_viaje || '' - '' ||',
'            TO_CHAR(vi.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') ||',
'            '' ('' || vi.estado || '')'' AS d,',
'            vi.id_viaje AS r',
'     FROM viajes vi',
'     JOIN vehiculos ve ON ve.placa = vi.placa',
'     WHERE ve.documento = :APP_USER',
'     ORDER BY vi.fecha_hora_salida DESC'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione un viaje -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102193735Z')
,p_updated_on=>wwv_flow_imp.dz('20261102193735Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10355495982062458946)
,p_name=>'P13_NUEVO_ESTADO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10355495765800458944)
,p_prompt=>'Nuevo Estado'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:En curso;en curso,Completado;completado,Cancelado;cancelado'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102193735Z')
,p_updated_on=>wwv_flow_imp.dz('20261102193735Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10387711836763096802)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cambiar estado'
,p_static_id=>'cambiar-estado'
,p_process_sql_clob=>'     wa_logica.cambiar_estado_viaje(:P13_ID_VIAJE, :P13_NUEVO_ESTADO, :APP_USER);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10355496001631458947)
,p_process_success_message=>'Estado del viaje actualizado.'
,p_internal_uid=>10387711836763096802
,p_created_on=>wwv_flow_imp.dz('20261102194833Z')
,p_updated_on=>wwv_flow_imp.dz('20261102194833Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00014
begin
wwv_flow_imp_page.create_page(
 p_id=>14
,p_name=>'Historial de viajes'
,p_alias=>'HISTORIAL-DE-VIAJES'
,p_step_title=>'Historial de viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10340962944052142878)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261102195932Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102200042Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'WA000001'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10391285559761573034)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102195932Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195932Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10391286655408573385)
,p_plug_name=>'Historial de viajes'
,p_static_id=>'historial-de-viajes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT vi.id_viaje AS "Viaje",',
'            TO_CHAR(vi.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') AS "Salida",',
'            CASE WHEN vi.fecha_hora_salida < wa_logica.ahora',
'                 THEN ''Pasado'' ELSE ''Futuro'' END AS "Tipo",',
'            vi.punto_origen AS "Origen",',
unistr('            vi.placa AS "Veh\00EDculo",'),
'            vi.tarifa AS "Tarifa",',
'            vi.estado AS "Estado",',
'            (SELECT COUNT(*)',
'               FROM solicitudes s',
'               JOIN paradas p ON p.id_parada = s.id_parada',
'              WHERE p.id_viaje = vi.id_viaje',
'                AND s.estado = ''aceptada'') AS "Pasajeros confirmados",',
'            (SELECT LISTAGG(e.nombre || '' '' || e.apellidos, '', '')',
'                    WITHIN GROUP (ORDER BY e.nombre)',
'               FROM solicitudes s',
'               JOIN paradas p     ON p.id_parada = s.id_parada',
'               JOIN estudiantes e ON e.documento = s.documento',
'              WHERE p.id_viaje = vi.id_viaje',
'                AND s.estado = ''aceptada'') AS "Nombres"',
'     FROM viajes vi',
'     JOIN vehiculos ve ON ve.placa = vi.placa',
'     WHERE ve.documento = :APP_USER',
'     ORDER BY vi.fecha_hora_salida DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200042Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'WA000001'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(10391286744229573385)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>10391286744229573385
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200042Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'WA000001'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10391290409203573401)
,p_db_column_name=>'Estado'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195936Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10391291222743573404)
,p_db_column_name=>'Nombres'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Nombres'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195936Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10391289187109573397)
,p_db_column_name=>'Origen'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Origen'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195936Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10391290843058573402)
,p_db_column_name=>'Pasajeros confirmados'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Pasajeros Confirmados'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195936Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10391288310773573393)
,p_db_column_name=>'Salida'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Salida'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195936Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10391289960031573400)
,p_db_column_name=>'Tarifa'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Tarifa'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195936Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10391288764494573395)
,p_db_column_name=>'Tipo'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Tipo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195936Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10391289512998573398)
,p_db_column_name=>unistr('Veh\00EDculo')
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>unistr('Veh\00EDculo')
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195936Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10391287992860573391)
,p_db_column_name=>'Viaje'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102195936Z')
,p_updated_on=>wwv_flow_imp.dz('20261102195936Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10391418156893580048)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>unistr('Viaje:Salida:Tipo:Origen:Veh\00EDculo:Tarifa:Estado:Pasajeros confirmados:Nombres')
,p_created_on=>wwv_flow_imp.dz('20261102200042Z')
,p_updated_on=>wwv_flow_imp.dz('20261102200042Z')
,p_created_by=>'WA000001'
,p_updated_by=>'WA000001'
);
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>'Mi perfil'
,p_alias=>'MI-PERFIL'
,p_step_title=>'Mi perfil'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10341088635717153334)
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261102205304Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102212304Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10402750949240894193)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102205304Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205304Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10402751811457894374)
,p_plug_name=>'Mi perfil'
,p_static_id=>'mi-perfil'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ESTUDIANTES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10402757748286894381)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10402758676671894382)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P20_DOCUMENTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10402759442318894383)
,p_branch_action=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212304Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10402752901523894376)
,p_name=>'P20_APELLIDOS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_item_source_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_prompt=>'Apellidos'
,p_source=>'APELLIDOS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10402753779867894377)
,p_name=>'P20_CELULAR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_item_source_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_prompt=>'Celular'
,p_source=>'CELULAR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>15
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10402753378322894376)
,p_name=>'P20_CORREO_INSTITUCIONAL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_item_source_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_prompt=>'Correo Institucional'
,p_source=>'CORREO_INSTITUCIONAL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10402752120432894374)
,p_name=>'P20_DOCUMENTO'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_item_source_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_source=>'DOCUMENTO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10402754162504894378)
,p_name=>'P20_ID_PROGRAMA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_item_source_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_prompt=>'Universidad y programa'
,p_source=>'ID_PROGRAMA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  SELECT u.nombre || '' - '' || p.nombre AS d, p.id_programa AS r',
'  FROM programas p',
'  JOIN universidades u ON u.id_universidad = p.id_universidad',
'  ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102210352Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10402752581197894375)
,p_name=>'P20_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_item_source_plug_id=>wwv_flow_imp.id(10402751811457894374)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(10387712071909096804)
,p_computation_sequence=>1
,p_computation_item=>'P20_DOCUMENTO'
,p_static_id=>'p20-documento'
,p_computation_point=>'BEFORE_HEADER'
,p_computation_type=>'ITEM_VALUE'
,p_computation=>'APP_USER'
,p_created_on=>wwv_flow_imp.dz('20261102212304Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212304Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10402759805739894383)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(10402751811457894374)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Mi perfil'
,p_static_id=>'initialize-form-mi-perfil'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>10402759805739894383
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10402760280431894384)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(10402751811457894374)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Mi perfil'
,p_static_id=>'process-form-mi-perfil'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10402760280431894384
,p_created_on=>wwv_flow_imp.dz('20261102205306Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205306Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00021
begin
wwv_flow_imp_page.create_page(
 p_id=>21
,p_name=>'Solicitar cupo'
,p_alias=>'SOLICITAR-CUPO'
,p_step_title=>'Solicitar cupo'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10341088635717153334)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261102214601Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102215206Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10410522600762211919)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102214601Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214601Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10387713650365096820)
,p_plug_name=>'Nueva solicitud'
,p_static_id=>'nueva-solicitud'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102214820Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214820Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10387713997223096823)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10387713650365096820)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Solicitar un cupo'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102215033Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215033Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10387714188685096825)
,p_branch_action=>'f?p=&APP_ID.:21:&SESSION.::&DEBUG.:21::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261102215206Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215206Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10387713875972096822)
,p_name=>'P21_ID_PARADA'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10387713650365096820)
,p_prompt=>'Punto de recogida'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT p.punto_recogida || '' ('' || l.nombre || '')'' AS d, p.id_parada AS r',
'     FROM paradas p',
'     JOIN localidades l ON l.id_localidad = p.id_localidad',
'     WHERE p.id_viaje = :P21_ID_VIAJE',
'     ORDER BY p.orden_parada'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_lov_cascade_parent_items=>'P21_ID_VIAJE'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102215033Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215033Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10387713757895096821)
,p_name=>'P21_ID_VIAJE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10387713650365096820)
,p_prompt=>'Viaje'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT ''Viaje '' || vi.id_viaje || '' - '' ||',
'            TO_CHAR(vi.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') || '' - '' ||',
'            vi.ruta_general || '' ($'' || vi.tarifa || '')'' AS d,',
'            vi.id_viaje AS r',
'     FROM viajes vi',
'     WHERE vi.estado = ''programado''',
'       AND vi.cupos_disponibles > 0',
'       AND vi.fecha_hora_salida > wa_logica.ahora',
'     ORDER BY vi.fecha_hora_salida'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione un viaje -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102214820Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214820Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10387714014572096824)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Solicitar cupo'
,p_static_id=>'solicitar-cupo'
,p_process_sql_clob=>'     wa_logica.solicitar_cupo(:P21_ID_PARADA, :APP_USER);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10387713997223096823)
,p_process_success_message=>'Solicitud enviada. El conductor debe aceptarla o rechazarla.'
,p_internal_uid=>10387714014572096824
,p_created_on=>wwv_flow_imp.dz('20261102215206Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215206Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00022
begin
wwv_flow_imp_page.create_page(
 p_id=>22
,p_name=>'Mis solicitudes'
,p_alias=>'MIS-SOLICITUDES'
,p_step_title=>'Mis solicitudes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10341088635717153334)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261102215907Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102220413Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10411599210838290504)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102215907Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215907Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10387715188175096835)
,p_plug_name=>'Cancelar solicitud'
,p_static_id=>'cancelar-solicitud'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102220413Z')
,p_updated_on=>wwv_flow_imp.dz('20261102220413Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(10387714288096096826)
,p_name=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT s.id_solicitud AS "Solicitud",',
'            vi.id_viaje AS "Viaje",',
'            TO_CHAR(vi.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') AS "Salida",',
'            e.nombre || '' '' || e.apellidos AS "Conductor",',
unistr('            ve.marca || '' '' || ve.modelo || '' ('' || ve.placa || '')'' AS "Veh\00EDculo",'),
'            p.punto_recogida AS "Punto de recogida",',
'            vi.tarifa AS "Costo",',
'            s.estado AS "Estado"',
'     FROM solicitudes s',
'     JOIN paradas p     ON p.id_parada = s.id_parada',
'     JOIN viajes vi     ON vi.id_viaje = p.id_viaje',
'     JOIN vehiculos ve  ON ve.placa = vi.placa',
'     JOIN estudiantes e ON e.documento = ve.documento',
'     WHERE s.documento = :APP_USER',
'     ORDER BY vi.fecha_hora_salida DESC'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102220027Z')
,p_updated_on=>wwv_flow_imp.dz('20261102220027Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387714663067096830)
,p_query_column_id=>4
,p_column_alias=>'Conductor'
,p_column_display_sequence=>40
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102220027Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387714924370096833)
,p_query_column_id=>7
,p_column_alias=>'Costo'
,p_column_display_sequence=>70
,p_column_heading=>'Costo'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102220027Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387715053823096834)
,p_query_column_id=>8
,p_column_alias=>'Estado'
,p_column_display_sequence=>80
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102220027Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387714894447096832)
,p_query_column_id=>6
,p_column_alias=>'Punto de recogida'
,p_column_display_sequence=>60
,p_column_heading=>'Punto De Recogida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102220027Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387714581827096829)
,p_query_column_id=>3
,p_column_alias=>'Salida'
,p_column_display_sequence=>30
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102220027Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387714372715096827)
,p_query_column_id=>1
,p_column_alias=>'Solicitud'
,p_column_display_sequence=>10
,p_column_heading=>'Solicitud'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102220027Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387714754905096831)
,p_query_column_id=>5
,p_column_alias=>unistr('Veh\00EDculo')
,p_column_display_sequence=>50
,p_column_heading=>unistr('Veh\00EDculo')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102220027Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10387714421481096828)
,p_query_column_id=>2
,p_column_alias=>'Viaje'
,p_column_display_sequence=>20
,p_column_heading=>'Viaje'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102220027Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10387715318211096837)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(10387715188175096835)
,p_button_name=>'CANCELAR_SOL'
,p_static_id=>'cancelar-sol'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancelar solicitud'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102220413Z')
,p_updated_on=>wwv_flow_imp.dz('20261102220413Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10387715574280096839)
,p_branch_action=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.:22::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261102220413Z')
,p_updated_on=>wwv_flow_imp.dz('20261102220413Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10387715264506096836)
,p_name=>'P22_ID_SOLICITUD'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10387715188175096835)
,p_prompt=>'Solicitud'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'     SELECT ''Solicitud '' || s.id_solicitud || '' - Viaje '' || p.id_viaje || '' - '' ||',
'            TO_CHAR(vi.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') || '' ('' || s.estado || '')'' AS d,',
'            s.id_solicitud AS r',
'     FROM solicitudes s',
'     JOIN paradas p ON p.id_parada = s.id_parada',
'     JOIN viajes vi ON vi.id_viaje = p.id_viaje',
'     WHERE s.documento = :APP_USER',
'       AND s.estado IN (''pendiente'',''aceptada'')',
'     ORDER BY vi.fecha_hora_salida'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102220413Z')
,p_updated_on=>wwv_flow_imp.dz('20261102220413Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10387715466280096838)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cancelar solicitud'
,p_static_id=>'cancelar-solicitud'
,p_process_sql_clob=>'     wa_logica.cancelar_solicitud(:P22_ID_SOLICITUD, :APP_USER);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10387715318211096837)
,p_process_success_message=>'Solicitud cancelada.'
,p_internal_uid=>10387715466280096838
,p_created_on=>wwv_flow_imp.dz('20261102220413Z')
,p_updated_on=>wwv_flow_imp.dz('20261102220413Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00030
begin
wwv_flow_imp_page.create_page(
 p_id=>30
,p_name=>'Tablero del conductor - RFA1'
,p_alias=>'TABLERO-DEL-CONDUCTOR-RFA1'
,p_step_title=>'Tablero del conductor - RFA1'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261102202151Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102232824Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10395915796040706927)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102202151Z')
,p_updated_on=>wwv_flow_imp.dz('20261102202151Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10395917422904707256)
,p_plug_name=>'Ingresos por conductor'
,p_static_id=>'chart-1'
,p_title=>'Ingresos por conductor'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261102202154Z')
,p_updated_on=>wwv_flow_imp.dz('20261102232509Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(10395917781272707258)
,p_region_id=>wwv_flow_imp.id(10395917422904707256)
,p_chart_type=>'area'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261102202154Z')
,p_updated_on=>wwv_flow_imp.dz('20261102232509Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(10395919486409707261)
,p_chart_id=>wwv_flow_imp.id(10395917781272707258)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    E.NOMBRE || '' '' || E.APELLIDOS AS CONDUCTOR,',
'    SUM(V.TARIFA * R.PASAJEROS) AS INGRESOS',
'FROM ESTUDIANTES E',
'JOIN VEHICULOS H',
'    ON E.DOCUMENTO = H.DOCUMENTO',
'JOIN VIAJES V',
'    ON H.PLACA = V.PLACA',
'JOIN (',
'    SELECT',
'        P.ID_VIAJE,',
'        COUNT(S.ID_SOLICITUD) AS PASAJEROS',
'    FROM PARADAS P',
'    JOIN SOLICITUDES S',
'        ON P.ID_PARADA = S.ID_PARADA',
'    WHERE S.ESTADO = ''aceptada''',
'    GROUP BY P.ID_VIAJE',
') R',
'    ON V.ID_VIAJE = R.ID_VIAJE',
'WHERE V.ESTADO = ''completado''',
'AND LOWER(E.DOCUMENTO)=LOWER(:APP_USER)',
'GROUP BY E.NOMBRE, E.APELLIDOS',
'ORDER BY INGRESOS DESC'))
,p_items_value_column_name=>'INGRESOS'
,p_items_label_column_name=>'CONDUCTOR'
,p_line_type=>'auto'
,p_marker_rendered=>'auto'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261102202154Z')
,p_updated_on=>wwv_flow_imp.dz('20261102232509Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10395918208126707259)
,p_chart_id=>wwv_flow_imp.id(10395917781272707258)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261102202154Z')
,p_updated_on=>wwv_flow_imp.dz('20261102202154Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10395918878385707260)
,p_chart_id=>wwv_flow_imp.id(10395917781272707258)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261102202154Z')
,p_updated_on=>wwv_flow_imp.dz('20261102202154Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10395925114814707558)
,p_plug_name=>'Viajes completados por conductor'
,p_static_id=>'chart-2'
,p_title=>'Viajes completados por conductor'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261102202157Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214719Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(10395925458307707560)
,p_region_id=>wwv_flow_imp.id(10395925114814707558)
,p_chart_type=>'pie'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'none'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
,p_created_on=>wwv_flow_imp.dz('20261102202157Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214719Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(10395925959452707561)
,p_chart_id=>wwv_flow_imp.id(10395925458307707560)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    E.NOMBRE || '' '' || E.APELLIDOS AS CONDUCTOR,',
'    COUNT(V.ID_VIAJE) AS TOTAL_VIAJES',
'FROM ESTUDIANTES E',
'JOIN VEHICULOS H',
'    ON E.DOCUMENTO = H.DOCUMENTO',
'JOIN VIAJES V',
'    ON H.PLACA = V.PLACA',
'WHERE V.ESTADO = ''completado''',
'GROUP BY',
'    E.DOCUMENTO,',
'    E.NOMBRE,',
'    E.APELLIDOS',
'ORDER BY TOTAL_VIAJES DESC'))
,p_items_value_column_name=>'TOTAL_VIAJES'
,p_items_label_column_name=>'CONDUCTOR'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
,p_items_label_display_as=>'LABEL'
,p_created_on=>wwv_flow_imp.dz('20261102202157Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214719Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10395930219152707877)
,p_plug_name=>'Pasajeros transportados'
,p_static_id=>'chart-3'
,p_title=>'Pasajeros transportados'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261102202201Z')
,p_updated_on=>wwv_flow_imp.dz('20261102232824Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(10395930593549707879)
,p_region_id=>wwv_flow_imp.id(10395930219152707877)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261102202201Z')
,p_updated_on=>wwv_flow_imp.dz('20261102232824Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(10395932262568707882)
,p_chart_id=>wwv_flow_imp.id(10395930593549707879)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    E.NOMBRE || '' '' || E.APELLIDOS AS CONDUCTOR,',
'    COUNT(S.ID_SOLICITUD) AS TOTAL_PASAJEROS',
'FROM ESTUDIANTES E',
'JOIN VEHICULOS H',
'    ON E.DOCUMENTO = H.DOCUMENTO',
'JOIN VIAJES V',
'    ON H.PLACA = V.PLACA',
'JOIN PARADAS P',
'    ON V.ID_VIAJE = P.ID_VIAJE',
'JOIN SOLICITUDES S',
'    ON P.ID_PARADA = S.ID_PARADA',
'WHERE V.ESTADO = ''completado''',
'  AND S.ESTADO = ''aceptada''',
'AND LOWER(E.DOCUMENTO) = LOWER(:APP_USER)',
'GROUP BY',
'    E.DOCUMENTO,',
'    E.NOMBRE,',
'    E.APELLIDOS',
'ORDER BY TOTAL_PASAJEROS DESC'))
,p_items_value_column_name=>'TOTAL_PASAJEROS'
,p_items_label_column_name=>'CONDUCTOR'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261102202201Z')
,p_updated_on=>wwv_flow_imp.dz('20261102232824Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10395931060652707880)
,p_chart_id=>wwv_flow_imp.id(10395930593549707879)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261102202201Z')
,p_updated_on=>wwv_flow_imp.dz('20261102202201Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10395931635525707881)
,p_chart_id=>wwv_flow_imp.id(10395930593549707879)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261102202201Z')
,p_updated_on=>wwv_flow_imp.dz('20261102202201Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00031
begin
wwv_flow_imp_page.create_page(
 p_id=>31
,p_name=>'Tablero del pasajero - RFA2'
,p_alias=>'TABLERO-DEL-PASAJERO-RFA2'
,p_step_title=>'Tablero del pasajero - RFA2'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261102233007Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102235014Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10429036245172453250)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102233008Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233008Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10429043614641453637)
,p_plug_name=>'Gastos estimados del pasajero'
,p_static_id=>'chart-1'
,p_title=>'Gastos estimados del pasajero'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261102233011Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233425Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(10429043928833453639)
,p_region_id=>wwv_flow_imp.id(10429043614641453637)
,p_chart_type=>'area'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261102233011Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233425Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(10429045677233453643)
,p_chart_id=>wwv_flow_imp.id(10429043928833453639)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    E.NOMBRE || '' '' || E.APELLIDOS AS PASAJERO,',
'    NVL(SUM(',
'        CASE',
'            WHEN S.ESTADO = ''aceptada''',
'            THEN V.TARIFA',
'            ELSE 0',
'        END',
'    ), 0) AS GASTO_ESTIMADO',
'FROM ESTUDIANTES E',
'LEFT JOIN SOLICITUDES S',
'    ON E.DOCUMENTO = S.DOCUMENTO',
'LEFT JOIN PARADAS P',
'    ON S.ID_PARADA = P.ID_PARADA',
'LEFT JOIN VIAJES V',
'    ON P.ID_VIAJE = V.ID_VIAJE',
'WHERE LOWER(E.DOCUMENTO) = LOWER(:APP_USER)',
'GROUP BY E.DOCUMENTO, E.NOMBRE, E.APELLIDOS'))
,p_items_value_column_name=>'GASTO_ESTIMADO'
,p_items_label_column_name=>'PASAJERO'
,p_line_type=>'auto'
,p_marker_rendered=>'auto'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261102233011Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233425Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10429044459920453640)
,p_chart_id=>wwv_flow_imp.id(10429043928833453639)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261102233011Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233011Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10429045052761453642)
,p_chart_id=>wwv_flow_imp.id(10429043928833453639)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261102233011Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233011Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10429062571788454239)
,p_plug_name=>'Estado de mis solicitudes'
,p_static_id=>'chart-2'
,p_title=>'Estado de mis solicitudes'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    S.ESTADO AS ESTADO_SOLICITUD,',
'    COUNT(*) AS TOTAL_SOLICITUDES',
'FROM SOLICITUDES S',
'WHERE LOWER(S.DOCUMENTO) = LOWER(:APP_USER)',
'GROUP BY S.ESTADO',
'ORDER BY TOTAL_SOLICITUDES DESC'))
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261102233017Z')
,p_updated_on=>wwv_flow_imp.dz('20261102234836Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(10429063038859454242)
,p_region_id=>wwv_flow_imp.id(10429062571788454239)
,p_chart_type=>'pie'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'none'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
,p_created_on=>wwv_flow_imp.dz('20261102233017Z')
,p_updated_on=>wwv_flow_imp.dz('20261102234836Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(10429063571808454244)
,p_chart_id=>wwv_flow_imp.id(10429063038859454242)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    S.ESTADO AS ESTADO_SOLICITUD,',
'    COUNT(*) AS TOTAL_SOLICITUDES',
'FROM SOLICITUDES S',
'WHERE LOWER(S.DOCUMENTO) = LOWER(:APP_USER)',
'GROUP BY S.ESTADO',
'ORDER BY TOTAL_SOLICITUDES DESC'))
,p_items_value_column_name=>'TOTAL_SOLICITUDES'
,p_items_label_column_name=>'ESTADO_SOLICITUD'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
,p_items_label_display_as=>'LABEL'
,p_created_on=>wwv_flow_imp.dz('20261102233017Z')
,p_updated_on=>wwv_flow_imp.dz('20261102234836Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10429078060282454850)
,p_plug_name=>'Mis solicitudes por localidad'
,p_static_id=>'chart-3'
,p_title=>'Mis solicitudes por localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261102233023Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235014Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(10429078453465454853)
,p_region_id=>wwv_flow_imp.id(10429078060282454850)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261102233023Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235014Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(10429080164686454858)
,p_chart_id=>wwv_flow_imp.id(10429078453465454853)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    L.NOMBRE AS LOCALIDAD,',
'    COUNT(S.ID_SOLICITUD) AS TOTAL_SOLICITUDES',
'FROM SOLICITUDES S',
'JOIN PARADAS P',
'    ON S.ID_PARADA = P.ID_PARADA',
'JOIN LOCALIDADES L',
'    ON P.ID_LOCALIDAD = L.ID_LOCALIDAD',
'WHERE LOWER(S.DOCUMENTO) = LOWER(:APP_USER)',
'GROUP BY L.NOMBRE',
'ORDER BY TOTAL_SOLICITUDES DESC'))
,p_items_value_column_name=>'TOTAL_SOLICITUDES'
,p_items_label_column_name=>'LOCALIDAD'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261102233024Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235014Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10429078901413454855)
,p_chart_id=>wwv_flow_imp.id(10429078453465454853)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261102233024Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233024Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10429079591386454856)
,p_chart_id=>wwv_flow_imp.id(10429078453465454853)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261102233024Z')
,p_updated_on=>wwv_flow_imp.dz('20261102233024Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00032
begin
wwv_flow_imp_page.create_page(
 p_id=>32
,p_name=>'RFC1 - Solicitudes por localidad'
,p_alias=>'RFC1-SOLICITUDES-POR-LOCALIDAD'
,p_step_title=>'RFC1 - Solicitudes por localidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261102235926Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261103022918Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10427968691061012396)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102235926Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235926Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10427969648971012729)
,p_plug_name=>'RFC1 - Solicitudes por localidad'
,p_static_id=>'rfc1-solicitudes-por-localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261102235929Z')
,p_updated_on=>wwv_flow_imp.dz('20261103022051Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(10427969917981012731)
,p_region_id=>wwv_flow_imp.id(10427969648971012729)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261102235929Z')
,p_updated_on=>wwv_flow_imp.dz('20261103022051Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(10427971683915012734)
,p_chart_id=>wwv_flow_imp.id(10427969917981012731)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    L.NOMBRE AS LOCALIDAD,',
'    COUNT(S.ID_SOLICITUD) AS TOTAL_SOLICITUDES',
'FROM LOCALIDADES L',
'JOIN PARADAS P',
'    ON L.ID_LOCALIDAD = P.ID_LOCALIDAD',
'JOIN SOLICITUDES S',
'    ON P.ID_PARADA = S.ID_PARADA',
'WHERE (',
'    :P32_FECHA_INICIO IS NULL',
'    OR S.FECHA_SOLICITUD >= TO_DATE(:P32_FECHA_INICIO, ''MM/DD/YYYY'')',
')',
'AND (',
'    :P32_FECHA_FIN IS NULL',
'    OR S.FECHA_SOLICITUD < TO_DATE(:P32_FECHA_FIN, ''MM/DD/YYYY'') + 1',
')',
'GROUP BY L.NOMBRE',
'ORDER BY TOTAL_SOLICITUDES DESC'))
,p_ajax_items_to_submit=>'P32_FECHA_INICIO,P32_FECHA_FIN'
,p_items_value_column_name=>'TOTAL_SOLICITUDES'
,p_group_short_desc_column_name=>'LOCALIDAD'
,p_items_label_column_name=>'LOCALIDAD'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261102235929Z')
,p_updated_on=>wwv_flow_imp.dz('20261103022051Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10427970425862012732)
,p_chart_id=>wwv_flow_imp.id(10427969917981012731)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261102235929Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235929Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10427971027418012733)
,p_chart_id=>wwv_flow_imp.id(10427969917981012731)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261102235929Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235929Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(2146018431115262906)
,p_name=>'P32_FECHA_FIN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10427969648971012729)
,p_prompt=>'Fecha final'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103021242Z')
,p_updated_on=>wwv_flow_imp.dz('20261103021242Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(2146018315536262905)
,p_name=>'P32_FECHA_INICIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10427969648971012729)
,p_item_display_point=>'EDIT'
,p_prompt=>'Fecha inicial'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103021242Z')
,p_updated_on=>wwv_flow_imp.dz('20261103021242Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(2146018597409262907)
,p_name=>'Actualizar grafica RFC1'
,p_static_id=>'actualizar-grafica-rfc1'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P32_FECHA_INICIO, P32_FECHA_FIN'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261103021242Z')
,p_updated_on=>wwv_flow_imp.dz('20261103022918Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(2146018672716262908)
,p_event_id=>wwv_flow_imp.id(2146018597409262907)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-show'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10427969648971012729)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103021242Z')
,p_updated_on=>wwv_flow_imp.dz('20261103022918Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00033
begin
wwv_flow_imp_page.create_page(
 p_id=>33
,p_name=>'RFC2 - Ingresos por localidad'
,p_alias=>'RFC2-INGRESOS-POR-LOCALIDAD'
,p_step_title=>'RFC2 - Ingresos por localidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261103023444Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261103024550Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10457624088774944206)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261103023444Z')
,p_updated_on=>wwv_flow_imp.dz('20261103023444Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10457625025808944325)
,p_plug_name=>'RFC2 - Ingresos por localidad'
,p_static_id=>'rfc2-ingresos-por-localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261103023445Z')
,p_updated_on=>wwv_flow_imp.dz('20261103024550Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(10457625378854944327)
,p_region_id=>wwv_flow_imp.id(10457625025808944325)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261103023445Z')
,p_updated_on=>wwv_flow_imp.dz('20261103024550Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(10457627063096944330)
,p_chart_id=>wwv_flow_imp.id(10457625378854944327)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    L.NOMBRE AS LOCALIDAD,',
'    NVL(SUM(V.TARIFA), 0) AS INGRESOS_ESTIMADOS',
'FROM LOCALIDADES L',
'JOIN PARADAS P',
'    ON L.ID_LOCALIDAD = P.ID_LOCALIDAD',
'JOIN SOLICITUDES S',
'    ON P.ID_PARADA = S.ID_PARADA',
'JOIN VIAJES V',
'    ON P.ID_VIAJE = V.ID_VIAJE',
'WHERE S.ESTADO = ''aceptada''',
'  AND V.ESTADO = ''completado''',
'  AND (',
'      :P33_FECHA_INICIO IS NULL',
'      OR V.FECHA_HORA_SALIDA >=',
'         TO_DATE(:P33_FECHA_INICIO, ''MM/DD/YYYY'')',
'  )',
'  AND (',
'      :P33_FECHA_FIN IS NULL',
'      OR V.FECHA_HORA_SALIDA <',
'         TO_DATE(:P33_FECHA_FIN, ''MM/DD/YYYY'') + 1',
'  )',
'GROUP BY L.NOMBRE',
'ORDER BY INGRESOS_ESTIMADOS DESC'))
,p_ajax_items_to_submit=>'P33_FECHA_INICIO,P33_FECHA_FIN'
,p_items_value_column_name=>'INGRESOS_ESTIMADOS'
,p_group_short_desc_column_name=>'LOCALIDAD'
,p_items_label_column_name=>'LOCALIDAD'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261103023445Z')
,p_updated_on=>wwv_flow_imp.dz('20261103024550Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10457625871903944328)
,p_chart_id=>wwv_flow_imp.id(10457625378854944327)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261103023445Z')
,p_updated_on=>wwv_flow_imp.dz('20261103023445Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10457626473551944329)
,p_chart_id=>wwv_flow_imp.id(10457625378854944327)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261103023445Z')
,p_updated_on=>wwv_flow_imp.dz('20261103023445Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(2146018809208262910)
,p_name=>'P33_FECHA_FIN'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10457625025808944325)
,p_item_display_point=>'EDIT'
,p_prompt=>'Fecha final'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103024550Z')
,p_updated_on=>wwv_flow_imp.dz('20261103024550Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(2146018735126262909)
,p_name=>'P33_FECHA_INICIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10457625025808944325)
,p_item_display_point=>'EDIT'
,p_prompt=>'Fecha inicial'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103024550Z')
,p_updated_on=>wwv_flow_imp.dz('20261103024550Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(2146018929509262911)
,p_name=>'Actualizar grafica RFC2'
,p_static_id=>'actualizar-grafica-rfc2'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P33_FECHA_INICIO, P33_FECHA_FIN'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261103024550Z')
,p_updated_on=>wwv_flow_imp.dz('20261103024550Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(2146019029542262912)
,p_event_id=>wwv_flow_imp.id(2146018929509262911)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10457625025808944325)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103024550Z')
,p_updated_on=>wwv_flow_imp.dz('20261103024550Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00034
begin
wwv_flow_imp_page.create_page(
 p_id=>34
,p_name=>'RFC3 - Viajes por conductor'
,p_alias=>'RFC3-VIAJES-POR-CONDUCTOR'
,p_step_title=>'RFC3 - Viajes por conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261103025420Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10461189507402678471)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261103025420Z')
,p_updated_on=>wwv_flow_imp.dz('20261103025420Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10461190729959678809)
,p_plug_name=>'RFC3 - Viajes por conductor'
,p_static_id=>'rfc3-viajes-por-conductor'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261103025423Z')
,p_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(10461191021825678810)
,p_region_id=>wwv_flow_imp.id(10461190729959678809)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261103025423Z')
,p_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(10461192765841678813)
,p_chart_id=>wwv_flow_imp.id(10461191021825678810)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    E.NOMBRE || '' '' || E.APELLIDOS AS CONDUCTOR,',
'    COUNT(DISTINCT V.ID_VIAJE) AS TOTAL_VIAJES',
'FROM ESTUDIANTES E',
'JOIN VEHICULOS H',
'    ON E.DOCUMENTO = H.DOCUMENTO',
'JOIN VIAJES V',
'    ON H.PLACA = V.PLACA',
'WHERE V.ESTADO = ''completado''',
'  AND (',
'      :P34_CONDUCTOR IS NULL',
'      OR E.DOCUMENTO = :P34_CONDUCTOR',
'  )',
'  AND (',
'      :P34_LOCALIDAD IS NULL',
'      OR EXISTS (',
'          SELECT 1',
'          FROM PARADAS P',
'          WHERE P.ID_VIAJE = V.ID_VIAJE',
'            AND P.ID_LOCALIDAD = :P34_LOCALIDAD',
'      )',
'  )',
'  AND (',
'      :P34_FECHA_INICIO IS NULL',
'      OR V.FECHA_HORA_SALIDA >=',
'         TO_DATE(:P34_FECHA_INICIO, ''MM/DD/YYYY'')',
'  )',
'  AND (',
'      :P34_FECHA_FIN IS NULL',
'      OR V.FECHA_HORA_SALIDA <',
'         TO_DATE(:P34_FECHA_FIN, ''MM/DD/YYYY'') + 1',
'  )',
'GROUP BY',
'    E.DOCUMENTO,',
'    E.NOMBRE,',
'    E.APELLIDOS',
'ORDER BY TOTAL_VIAJES DESC'))
,p_ajax_items_to_submit=>'P34_CONDUCTOR,P34_LOCALIDAD,P34_FECHA_INICIO,P34_FECHA_FIN'
,p_items_value_column_name=>'TOTAL_VIAJES'
,p_group_short_desc_column_name=>'CONDUCTOR'
,p_items_label_column_name=>'CONDUCTOR'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261103025423Z')
,p_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10461191580138678811)
,p_chart_id=>wwv_flow_imp.id(10461191021825678810)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261103025423Z')
,p_updated_on=>wwv_flow_imp.dz('20261103025423Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(10461192119248678812)
,p_chart_id=>wwv_flow_imp.id(10461191021825678810)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261103025423Z')
,p_updated_on=>wwv_flow_imp.dz('20261103025423Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(2146019132196262913)
,p_name=>'P34_CONDUCTOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10461190729959678809)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT',
'    E.NOMBRE || '' '' || E.APELLIDOS AS NOMBRE,',
'    E.DOCUMENTO AS DOCUMENTO',
'FROM ESTUDIANTES E',
'JOIN VEHICULOS H',
'    ON E.DOCUMENTO = H.DOCUMENTO',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'Todos los conductores'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103030809Z')
,p_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(2146019459048262916)
,p_name=>'P34_FECHA_FIN'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10461190729959678809)
,p_prompt=>'Fecha Fin'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103030809Z')
,p_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(2146019309235262915)
,p_name=>'P34_FECHA_INICIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10461190729959678809)
,p_prompt=>'Fecha Inicio'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103030809Z')
,p_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(2146019232184262914)
,p_name=>'P34_LOCALIDAD'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10461190729959678809)
,p_prompt=>'Localidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    NOMBRE,',
'    ID_LOCALIDAD',
'FROM LOCALIDADES',
'ORDER BY NOMBRE'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'Todas las localidades'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103030809Z')
,p_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(2146019520382262917)
,p_name=>'Actualizar grafica RFC3'
,p_static_id=>'actualizar-grafica-rfc3'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P34_CONDUCTOR, P34_LOCALIDAD, P34_FECHA_INICIO, P34_FECHA_FIN'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261103030809Z')
,p_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(2146019647270262918)
,p_event_id=>wwv_flow_imp.id(2146019520382262917)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(10461190729959678809)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261103030809Z')
,p_updated_on=>wwv_flow_imp.dz('20261103030809Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00040
begin
wwv_flow_imp_page.create_page(
 p_id=>40
,p_name=>unistr('Crear rese\00F1a de conductor')
,p_alias=>unistr('CREAR-RESE\00D1A-DE-CONDUCTOR')
,p_step_title=>unistr('Crear rese\00F1a de conductor')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261130213316Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261202022211Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18918965893316981357)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130213317Z')
,p_updated_on=>wwv_flow_imp.dz('20261130213317Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19554028340784794338)
,p_plug_name=>unistr('Crear rese\00F1a de conductor')
,p_static_id=>unistr('crear-rese\00F1a-de-conductor')
,p_title=>unistr('Crear rese\00F1a de conductor')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202022211Z')
,p_updated_on=>wwv_flow_imp.dz('20261202022211Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19554028706662794342)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19554028340784794338)
,p_button_name=>'GUARDAR'
,p_static_id=>'guardar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Guardar rese\00F1a')
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261202022211Z')
,p_updated_on=>wwv_flow_imp.dz('20261202022211Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19554028509431794340)
,p_name=>'P40_CALIFICACION'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19554028340784794338)
,p_prompt=>unistr('Calificaci\00F3n del conductor')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT LEVEL || CASE WHEN LEVEL = 1 THEN '' estrella'' ELSE '' estrellas'' END AS d, LEVEL AS r',
'  FROM dual CONNECT BY LEVEL <= 5',
' ORDER BY 2 DESC'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Selecciona --'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202022211Z')
,p_updated_on=>wwv_flow_imp.dz('20261202022211Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19554028631684794341)
,p_name=>'P40_COMENTARIO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19554028340784794338)
,p_prompt=>'Comentario sobre el conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>1000
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202022211Z')
,p_updated_on=>wwv_flow_imp.dz('20261202022211Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19554028494141794339)
,p_name=>'P40_VIAJE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19554028340784794338)
,p_prompt=>'Viaje que deseas calificar'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Viaje '' || v.id_viaje || '' - '' || TO_CHAR(v.fecha_hora_salida, ''DD/MM/YYYY'')',
'       || '' - Conductor: '' || ec.nombre || '' '' || ec.apellidos AS d,',
'       v.id_viaje AS r',
'  FROM viajes v',
'  JOIN vehiculos ve   ON ve.placa = v.placa',
'  JOIN estudiantes ec ON ec.documento = ve.documento',
' WHERE v.estado = ''completado''',
'   AND EXISTS (SELECT 1',
'                 FROM paradas p',
'                 JOIN solicitudes s ON s.id_parada = p.id_parada',
'                WHERE p.id_viaje = v.id_viaje',
'                  AND s.documento = UPPER(:APP_USER)',
'                  AND s.estado = ''aceptada'')',
' ORDER BY v.fecha_hora_salida DESC'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Selecciona un viaje --'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202022211Z')
,p_updated_on=>wwv_flow_imp.dz('20261202022211Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(19554028819268794343)
,p_validation_name=>unistr('Particip\00F3 en el viaje')
,p_static_id=>unistr('particip\00F3-en-el-viaje')
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  n NUMBER;',
'BEGIN',
'  SELECT COUNT(*) INTO n',
'    FROM viajes v',
'    JOIN paradas p     ON p.id_viaje = v.id_viaje',
'    JOIN solicitudes s ON s.id_parada = p.id_parada',
'   WHERE v.id_viaje  = :P40_VIAJE',
'     AND v.estado    = ''completado''',
'     AND s.documento = UPPER(:APP_USER)',
'     AND s.estado    = ''aceptada'';',
'  IF n = 0 THEN',
unistr('    RETURN ''Solo puedes rese\00F1ar viajes completados en los que tu solicitud fue aceptada.'';'),
'  END IF;',
'  RETURN NULL;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_when_button_pressed=>wwv_flow_imp.id(19554028706662794342)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261202022211Z')
,p_updated_on=>wwv_flow_imp.dz('20261202022211Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19554028946534794344)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Crear rese\00F1a en MongoDB')
,p_static_id=>unistr('crear-rese\00F1a-en-mongodb')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_body CLOB;',
'BEGIN',
'  SELECT JSON_OBJECT(',
'           ''viaje_id''                 VALUE v.id_viaje,',
'           ''conductor_documento''      VALUE ve.documento,',
'           ''conductor_nombre''         VALUE ec.nombre || '' '' || ec.apellidos,',
'           ''pasajero_nombre''          VALUE ep.nombre || '' '' || ep.apellidos,',
'           ''calificacion''             VALUE TO_NUMBER(:P40_CALIFICACION),',
'           ''comentario''               VALUE :P40_COMENTARIO,',
'           ''universidad_conductor_id'' VALUE pr.id_universidad,',
'           ''zona_tarifaria_origen''    VALUE wa_zona_viaje(v.id_viaje),',
'           ''fecha_viaje''              VALUE TO_CHAR(v.fecha_hora_salida + INTERVAL ''5'' HOUR, ''YYYY-MM-DD"T"HH24:MI:SS'') || ''Z'')',
'    INTO l_body',
'    FROM viajes v',
'    JOIN vehiculos ve   ON ve.placa = v.placa',
'    JOIN estudiantes ec ON ec.documento = ve.documento',
'    JOIN programas pr   ON pr.id_programa = ec.id_programa',
'    JOIN estudiantes ep ON ep.documento = UPPER(:APP_USER)',
'   WHERE v.id_viaje = :P40_VIAJE;',
'',
'  wa_api.enviar(''POST'', ''/resenas'', l_body);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM_TEXT#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(19554028706662794342)
,p_process_success_message=>unistr('Rese\00F1a publicada correctamente.')
,p_internal_uid=>19554028946534794344
,p_created_on=>wwv_flow_imp.dz('20261202022211Z')
,p_updated_on=>wwv_flow_imp.dz('20261202022211Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00041
begin
wwv_flow_imp_page.create_page(
 p_id=>41
,p_name=>unistr('Rese\00F1as p\00FAblicas de conductores')
,p_alias=>unistr('RESE\00D1AS-P\00DABLICAS-DE-CONDUCTORES')
,p_step_title=>unistr('Rese\00F1as p\00FAblicas de conductores')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261130230500Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261202023723Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19112975652911531785)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130230501Z')
,p_updated_on=>wwv_flow_imp.dz('20261130230501Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19554029080389794345)
,p_name=>unistr('Rese\00F1as p\00FAblicas')
,p_static_id=>unistr('rese\00F1as-p\00FAblicas')
,p_title=>unistr('Rese\00F1as p\00FAblicas')
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TO_CHAR(TO_TIMESTAMP(SUBSTR(j.fecha, 1, 19), ''YYYY-MM-DD"T"HH24:MI:SS''), ''DD/MM/YYYY HH24:MI'') AS "Fecha",',
unistr('       j.calificacion AS "Calificaci\00F3n",'),
'       j.comentario   AS "Comentario",',
'       j.pasajero     AS "Pasajero",',
unistr('       j.votos        AS "Votos \00FAtiles",'),
'       j.respuesta    AS "Respuesta del conductor"',
'  FROM JSON_TABLE(',
'         wa_api.get(''/resenas?conductor_documento='' || NVL(:P41_CONDUCTOR, ''NINGUNO'')',
'                    || CHR(38) || ''orden='' || NVL(:P41_ORDEN, ''fecha'')',
'                    || CHR(38) || ''tamanio=50''),',
'         ''$.items[*]'' COLUMNS (',
'           n            FOR ORDINALITY,',
'           fecha        VARCHAR2(40)   PATH ''$.fecha_creacion'',',
'           calificacion NUMBER         PATH ''$.calificacion'',',
'           comentario   VARCHAR2(1000) PATH ''$.comentario'',',
'           pasajero     VARCHAR2(150)  PATH ''$.pasajero_nombre'',',
'           votos        NUMBER         PATH ''$.votos_utiles'',',
'           respuesta    VARCHAR2(1000) PATH ''$.respuesta.texto'')) j',
' ORDER BY j.n'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P41_CONDUCTOR,P41_ORDEN'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>5
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261202023722Z')
,p_updated_on=>wwv_flow_imp.dz('20261202023722Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554029406247794349)
,p_query_column_id=>2
,p_column_alias=>unistr('Calificaci\00F3n')
,p_column_display_sequence=>20
,p_column_heading=>unistr('Calificaci\00F3n')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202023722Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554029529415794350)
,p_query_column_id=>3
,p_column_alias=>'Comentario'
,p_column_display_sequence=>30
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202023722Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554029367079794348)
,p_query_column_id=>1
,p_column_alias=>'Fecha'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202023722Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576609347454744001)
,p_query_column_id=>4
,p_column_alias=>'Pasajero'
,p_column_display_sequence=>40
,p_column_heading=>'Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202023722Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576609511972744003)
,p_query_column_id=>6
,p_column_alias=>'Respuesta del conductor'
,p_column_display_sequence=>60
,p_column_heading=>'Respuesta Del Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202023722Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576609451174744002)
,p_query_column_id=>5
,p_column_alias=>unistr('Votos \00FAtiles')
,p_column_display_sequence=>50
,p_column_heading=>unistr('Votos \00DAtiles')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202023722Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19554029171280794346)
,p_name=>'P41_CONDUCTOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19554029080389794345)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre || '' '' || e.apellidos || '' ('' || e.documento || '')'' AS d, e.documento AS r',
'  FROM estudiantes e',
' WHERE e.rol = ''CONDUCTOR''',
' ORDER BY e.documento'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Selecciona un conductor --'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'page_action_on_selection', 'SUBMIT')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202023722Z')
,p_updated_on=>wwv_flow_imp.dz('20261202023722Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19554029215468794347)
,p_name=>'P41_ORDEN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19554029080389794345)
,p_item_default=>'fecha'
,p_prompt=>'Ordenar por'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Fecha'' d, ''fecha'' r FROM dual',
'UNION ALL',
'SELECT ''Utilidad'', ''utilidad'' FROM dual'))
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'page_action_on_selection', 'SUBMIT')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202023722Z')
,p_updated_on=>wwv_flow_imp.dz('20261202023722Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00042
begin
wwv_flow_imp_page.create_page(
 p_id=>42
,p_name=>unistr('Mis rese\00F1as')
,p_alias=>unistr('MIS-RESE\00D1AS')
,p_step_title=>unistr('Mis rese\00F1as')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261130234446Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19220526373088770357)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130234447Z')
,p_updated_on=>wwv_flow_imp.dz('20261130234447Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19576610622039744014)
,p_plug_name=>unistr('Editar o eliminar mi rese\00F1a')
,p_static_id=>unistr('editar-o-eliminar-mi-rese\00F1a')
,p_title=>unistr('Editar o eliminar mi rese\00F1a')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19576609689315744004)
,p_name=>unistr('Historial de mis rese\00F1as')
,p_static_id=>unistr('historial-de-mis-rese\00F1as')
,p_title=>unistr('Historial de mis rese\00F1as')
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TO_CHAR(TO_TIMESTAMP(SUBSTR(j.fecha, 1, 19), ''YYYY-MM-DD"T"HH24:MI:SS''), ''DD/MM/YYYY HH24:MI'') AS "Fecha",',
'       j.viaje                                  AS "Viaje",',
'       NVL(j.conductor, j.conductor_doc)        AS "Conductor",',
unistr('       j.calificacion                           AS "Calificaci\00F3n",'),
'       j.comentario                             AS "Comentario",',
'       UPPER(j.estado)                          AS "Estado",',
'       CASE WHEN j.eliminada_por IS NULL THEN NULL',
'            WHEN j.eliminada_por = UPPER(:APP_USER) THEN ''Yo (pasajero)''',
'            ELSE ''El conductor'' END             AS "Eliminada por",',
unistr('       CASE WHEN j.respuesta IS NOT NULL THEN ''S\00ED'' ELSE ''No'' END AS "\00BFRecibi\00F3 respuesta?",'),
'       j.respuesta                              AS "Respuesta del conductor"',
'  FROM JSON_TABLE(',
'         wa_api.get(''/mis-resenas''),',
'         ''$.items[*]'' COLUMNS (',
'           n             FOR ORDINALITY,',
'           fecha         VARCHAR2(40)   PATH ''$.fecha_creacion'',',
'           viaje         NUMBER         PATH ''$.viaje_id'',',
'           conductor     VARCHAR2(150)  PATH ''$.conductor_nombre'',',
'           conductor_doc VARCHAR2(40)   PATH ''$.conductor_documento'',',
'           calificacion  NUMBER         PATH ''$.calificacion'',',
'           comentario    VARCHAR2(1000) PATH ''$.comentario'',',
'           estado        VARCHAR2(20)   PATH ''$.estado'',',
'           eliminada_por VARCHAR2(40)   PATH ''$.eliminada_por'',',
'           respuesta     VARCHAR2(1000) PATH ''$.respuesta.texto'')) j',
' ORDER BY j.n'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576610050637744008)
,p_query_column_id=>4
,p_column_alias=>unistr('Calificaci\00F3n')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Calificaci\00F3n')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576610125691744009)
,p_query_column_id=>5
,p_column_alias=>'Comentario'
,p_column_display_sequence=>50
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576609903767744007)
,p_query_column_id=>3
,p_column_alias=>'Conductor'
,p_column_display_sequence=>30
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576610363379744011)
,p_query_column_id=>7
,p_column_alias=>'Eliminada por'
,p_column_display_sequence=>70
,p_column_heading=>'Eliminada Por'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576610260892744010)
,p_query_column_id=>6
,p_column_alias=>'Estado'
,p_column_display_sequence=>60
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576609770478744005)
,p_query_column_id=>1
,p_column_alias=>'Fecha'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576610598552744013)
,p_query_column_id=>9
,p_column_alias=>'Respuesta del conductor'
,p_column_display_sequence=>90
,p_column_heading=>'Respuesta Del Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576609804968744006)
,p_query_column_id=>2
,p_column_alias=>'Viaje'
,p_column_display_sequence=>20
,p_column_heading=>'Viaje'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576610497196744012)
,p_query_column_id=>8
,p_column_alias=>unistr('\00BFRecibi\00F3 respuesta?')
,p_column_display_sequence=>80
,p_column_heading=>unistr('\00BFrecibi\00F3 Respuesta?')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19576611026558744018)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19576610622039744014)
,p_button_name=>'EDITAR'
,p_static_id=>'editar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Guardar cambios'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19576611185582744019)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(19576610622039744014)
,p_button_name=>'ELIMINAR'
,p_static_id=>'eliminar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Eliminar mi rese\00F1a')
,p_confirm_message=>unistr('\00BFSeguro que quieres eliminar tu rese\00F1a?')
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19576610816069744016)
,p_name=>'P42_CALIFICACION'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19576610622039744014)
,p_prompt=>unistr('Nueva calificaci\00F3n')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT LEVEL || CASE WHEN LEVEL = 1 THEN '' estrella'' ELSE '' estrellas'' END AS d, LEVEL AS r',
'  FROM dual CONNECT BY LEVEL <= 5',
' ORDER BY 2 DESC'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Sin cambio --'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19576610906307744017)
,p_name=>'P42_COMENTARIO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19576610622039744014)
,p_prompt=>'Nuevo comentario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>1000
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19576610798986744015)
,p_name=>'P42_RESENA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19576610622039744014)
,p_prompt=>unistr('Rese\00F1a')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Viaje '' || j.viaje || '' | '' || j.calificacion || '' estrellas | '' || SUBSTR(j.comentario, 1, 50) AS d,',
'       j.id AS r',
'  FROM JSON_TABLE(',
'         wa_api.get(''/mis-resenas''),',
'         ''$.items[*]'' COLUMNS (',
'           n            FOR ORDINALITY,',
'           id           VARCHAR2(50)   PATH ''$.id'',',
'           viaje        NUMBER         PATH ''$.viaje_id'',',
'           calificacion NUMBER         PATH ''$.calificacion'',',
'           comentario   VARCHAR2(1000) PATH ''$.comentario'',',
'           estado       VARCHAR2(20)   PATH ''$.estado'')) j',
' WHERE j.estado = ''publicada''',
' ORDER BY j.n'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>unistr('-- Selecciona una rese\00F1a --')
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19576611229254744020)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Editar rese\00F1a')
,p_static_id=>unistr('editar-rese\00F1a')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_body CLOB;',
'BEGIN',
'  IF :P42_RESENA IS NULL THEN',
unistr('    raise_application_error(-20010, ''Selecciona una rese\00F1a.'');'),
'  END IF;',
'  IF :P42_CALIFICACION IS NULL AND TRIM(:P42_COMENTARIO) IS NULL THEN',
unistr('    raise_application_error(-20011, ''Cambia la calificaci\00F3n o el comentario.'');'),
'  END IF;',
'  SELECT JSON_OBJECT(''calificacion'' VALUE TO_NUMBER(:P42_CALIFICACION),',
'                     ''comentario''   VALUE TRIM(:P42_COMENTARIO)',
'                     ABSENT ON NULL)',
'    INTO l_body FROM dual;',
'  wa_api.enviar(''PATCH'', ''/resenas/'' || :P42_RESENA, l_body);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM_TEXT#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(19576611026558744018)
,p_process_success_message=>unistr('Rese\00F1a actualizada')
,p_internal_uid=>19576611229254744020
,p_created_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19576611387861744021)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Eliminar rese\00F1a')
,p_static_id=>unistr('eliminar-rese\00F1a')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  IF :P42_RESENA IS NULL THEN',
unistr('    raise_application_error(-20010, ''Selecciona una rese\00F1a.'');'),
'  END IF;',
'  wa_api.enviar(''DELETE'', ''/resenas/'' || :P42_RESENA);',
'  :P42_RESENA := NULL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM_TEXT#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(19576611185582744019)
,p_process_success_message=>unistr('Rese\00F1a eliminada. Ya no aparece en el perfil p\00FAblico del conductor.')
,p_internal_uid=>19576611387861744021
,p_created_on=>wwv_flow_imp.dz('20261202031652Z')
,p_updated_on=>wwv_flow_imp.dz('20261202031652Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00045
begin
wwv_flow_imp_page.create_page(
 p_id=>45
,p_name=>'RFC1 - Top 10 conductores'
,p_alias=>'RFC1-TOP-10-CONDUCTORES'
,p_step_title=>'RFC1 - Top 10 conductores'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261130235709Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19215674260290150226)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130235709Z')
,p_updated_on=>wwv_flow_imp.dz('20261130235709Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19576611410463744022)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19576611976048744027)
,p_name=>'Top 10 conductores'
,p_static_id=>'top-10-conductores'
,p_title=>'Top 10 conductores'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH m AS (',
'  SELECT * FROM JSON_TABLE(',
'    wa_api.get(''/consultas/rfc1?desde='' || NVL(:P45_DESDE, ''2026-01-01'')',
'               || CHR(38) || ''hasta='' || NVL(:P45_HASTA, ''2026-12-31'')',
'               || CHR(38) || ''zona='' || UTL_URL.ESCAPE(NVL(:P45_ZONA, ''Todas''))),',
'    ''$.items[*]'' COLUMNS (',
'      n        FOR ORDINALITY,',
'      doc      VARCHAR2(40) PATH ''$.conductor_documento'',',
'      promedio NUMBER       PATH ''$.calificacion_promedio'',',
'      total    NUMBER       PATH ''$.total_resenas''))',
')',
'SELECT m.n                            AS "Puesto",',
'       e.documento                    AS "Documento",',
'       e.nombre || '' '' || e.apellidos AS "Conductor",',
unistr('       m.promedio                     AS "Calificaci\00F3n promedio",'),
unistr('       m.total                        AS "Total rese\00F1as",'),
'       (SELECT COUNT(*)',
'          FROM viajes v',
'          JOIN vehiculos ve ON ve.placa = v.placa',
'         WHERE ve.documento = m.doc',
'           AND v.estado = ''completado''',
'           AND v.fecha_hora_salida >= TO_DATE(NVL(:P45_DESDE, ''2026-01-01''), ''YYYY-MM-DD'')',
'           AND v.fecha_hora_salida <  TO_DATE(NVL(:P45_HASTA, ''2026-12-31''), ''YYYY-MM-DD'') + 1',
'           AND (NVL(:P45_ZONA, ''Todas'') = ''Todas'' OR wa_zona_viaje(v.id_viaje) = :P45_ZONA)',
unistr('       ) AS "Viajes completados en el per\00EDodo"'),
'  FROM m',
'  JOIN estudiantes e ON e.documento = m.doc',
' ORDER BY m.n'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P45_DESDE,P45_HASTA,P45_ZONA'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576612325829744031)
,p_query_column_id=>4
,p_column_alias=>unistr('Calificaci\00F3n promedio')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Calificaci\00F3n Promedio')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576612288025744030)
,p_query_column_id=>3
,p_column_alias=>'Conductor'
,p_column_display_sequence=>30
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576612148155744029)
,p_query_column_id=>2
,p_column_alias=>'Documento'
,p_column_display_sequence=>20
,p_column_heading=>'Documento'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576612027120744028)
,p_query_column_id=>1
,p_column_alias=>'Puesto'
,p_column_display_sequence=>10
,p_column_heading=>'Puesto'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576612450212744032)
,p_query_column_id=>5
,p_column_alias=>unistr('Total rese\00F1as')
,p_column_display_sequence=>50
,p_column_heading=>unistr('Total Rese\00F1as')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576612565851744033)
,p_query_column_id=>6
,p_column_alias=>unistr('Viajes completados en el per\00EDodo')
,p_column_display_sequence=>60
,p_column_heading=>unistr('Viajes Completados En El Per\00EDodo')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19576611898805744026)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19576611410463744022)
,p_button_name=>'FILTRAR'
,p_static_id=>'filtrar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'FILTRAR'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19576611502890744023)
,p_name=>'P45_DESDE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19576611410463744022)
,p_item_default=>'2026-01-01'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19576611603227744024)
,p_name=>'P45_HASTA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19576611410463744022)
,p_item_default=>'2026-12-31'
,p_prompt=>'New'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19576611706184744025)
,p_name=>'P45_ZONA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(19576611410463744022)
,p_item_default=>'Todas'
,p_prompt=>'Zona tarifaria de origen'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Todas'' d, ''Todas'' r FROM dual',
'UNION ALL SELECT ''Zona Norte'', ''Zona Norte'' FROM dual',
'UNION ALL SELECT ''Zona Centro'', ''Zona Centro'' FROM dual',
'UNION ALL SELECT ''Zona Occidente'', ''Zona Occidente'' FROM dual'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202032450Z')
,p_updated_on=>wwv_flow_imp.dz('20261202032450Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00046
begin
wwv_flow_imp_page.create_page(
 p_id=>46
,p_name=>unistr('RFC2 - Evoluci\00F3n de reputaci\00F3n')
,p_alias=>unistr('RFC2-EVOLUCI\00D3N-DE-REPUTACI\00D3N')
,p_step_title=>unistr('RFC2 - Evoluci\00F3n de reputaci\00F3n')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261201000308Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19222254076617186151)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201000308Z')
,p_updated_on=>wwv_flow_imp.dz('20261201000308Z')
,p_created_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
,p_updated_by=>'F.SAAVEDRA1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19576613053967744038)
,p_plug_name=>unistr('Calificaci\00F3n promedio por mes')
,p_static_id=>unistr('calificaci\00F3n-promedio-por-mes')
,p_title=>unistr('Calificaci\00F3n promedio por mes')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261202034420Z')
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(19576613163597744039)
,p_region_id=>wwv_flow_imp.id(19576613053967744038)
,p_chart_type=>'line'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261202034421Z')
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(19576613225866744040)
,p_chart_id=>wwv_flow_imp.id(19576613163597744039)
,p_static_id=>'new_1'
,p_seq=>10
,p_name=>'New'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT LPAD(j.mes, 2, ''0'') AS mes,',
'       j.promedio          AS promedio',
'  FROM JSON_TABLE(',
'         wa_api.get(''/consultas/rfc2?conductor='' || NVL(:P46_CONDUCTOR, ''WA000001'')',
'                    || CHR(38) || ''anio='' || NVL(:P46_ANIO, ''2026'')),',
'         ''$.items[*]'' COLUMNS (',
'           mes      NUMBER PATH ''$.mes'',',
'           promedio NUMBER PATH ''$.calificacion_promedio'')) j',
' ORDER BY j.mes'))
,p_ajax_items_to_submit=>'P46_CONDUCTOR,P46_ANIO'
,p_items_value_column_name=>'PROMEDIO'
,p_items_label_column_name=>'MES'
,p_line_style=>'solid'
,p_line_type=>'auto'
,p_marker_rendered=>'auto'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261202034421Z')
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19576613311734744041)
,p_chart_id=>wwv_flow_imp.id(19576613163597744039)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261202034421Z')
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19576613458312744042)
,p_chart_id=>wwv_flow_imp.id(19576613163597744039)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261202034421Z')
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19576613537305744043)
,p_name=>'Detalle mensual'
,p_static_id=>'detalle-mensual'
,p_title=>'Detalle mensual'
,p_template=>4075786578761660127
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TO_CHAR(TO_DATE(LPAD(j.mes, 2, ''0''), ''MM''), ''Month'', ''NLS_DATE_LANGUAGE=SPANISH'') AS "Mes",',
unistr('       j.promedio AS "Calificaci\00F3n promedio",'),
unistr('       j.total    AS "Rese\00F1as del mes"'),
'  FROM JSON_TABLE(',
'         wa_api.get(''/consultas/rfc2?conductor='' || NVL(:P46_CONDUCTOR, ''WA000001'')',
'                    || CHR(38) || ''anio='' || NVL(:P46_ANIO, ''2026'')),',
'         ''$.items[*]'' COLUMNS (',
'           mes      NUMBER PATH ''$.mes'',',
'           promedio NUMBER PATH ''$.calificacion_promedio'',',
'           total    NUMBER PATH ''$.total_resenas'')) j',
' ORDER BY j.mes'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P46_CONDUCTOR,P46_ANIO'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261202034420Z')
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576613719938744045)
,p_query_column_id=>2
,p_column_alias=>unistr('Calificaci\00F3n promedio')
,p_column_display_sequence=>20
,p_column_heading=>unistr('Calificaci\00F3n Promedio')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576613691998744044)
,p_query_column_id=>1
,p_column_alias=>'Mes'
,p_column_display_sequence=>10
,p_column_heading=>'Mes'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19576613854119744046)
,p_query_column_id=>3
,p_column_alias=>unistr('Rese\00F1as del mes')
,p_column_display_sequence=>30
,p_column_heading=>unistr('Rese\00F1as Del Mes')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19576612605681744034)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202034420Z')
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19576612973383744037)
,p_name=>'P46_ANIO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19576612605681744034)
,p_item_default=>'2026'
,p_prompt=>unistr('A\00F1o')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'SELECT ''2026'' d, ''2026'' r FROM dual UNION ALL SELECT ''2025'', ''2025'' FROM dual'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'page_action_on_selection', 'SUBMIT')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202034421Z')
,p_updated_on=>wwv_flow_imp.dz('20261202034421Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19576612711187744035)
,p_name=>'P46_CONDUCTOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19576612605681744034)
,p_item_default=>'WA000001'
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre || '' '' || e.apellidos || '' ('' || e.documento || '')'' AS d, e.documento AS r',
'  FROM estudiantes e WHERE e.rol = ''CONDUCTOR'' ORDER BY e.documento'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'page_action_on_selection', 'SUBMIT')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202034420Z')
,p_updated_on=>wwv_flow_imp.dz('20261202034420Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00050
begin
wwv_flow_imp_page.create_page(
 p_id=>50
,p_name=>'Calificar pasajero'
,p_alias=>'CALIFICAR-PASAJERO'
,p_step_title=>'Calificar pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261201200158Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19498946932181379179)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201200158Z')
,p_updated_on=>wwv_flow_imp.dz('20261201200158Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10387716013693096844)
,p_plug_name=>'New'
,p_static_id=>'new'
,p_title=>'Calificar pasajero'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19500056482003460802)
,p_name=>unistr('Perfil p\00FAblico del pasajero')
,p_static_id=>unistr('perfil-p\00FAblico-del-pasajero')
,p_title=>unistr('Perfil p\00FAblico del pasajero')
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT j.promedio_general AS "Promedio del pasajero",',
'       j.total            AS "Total calificaciones",',
'       SUBSTR(REPLACE(j.fecha, ''T'', '' ''), 1, 16) AS "Fecha",',
'       j.viaje            AS "Viaje",',
unistr('       j.calificacion     AS "Calificaci\00F3n",'),
'       j.comentario       AS "Comentario"',
'  FROM JSON_TABLE(',
'         wa_api.get(''/pasajeros/'' || NVL(:P50_PASAJERO, ''NINGUNO'') || ''/calificaciones?tamanio=50''),',
'         ''$'' COLUMNS (',
'           promedio_general NUMBER PATH ''$.calificacion_promedio'',',
'           total            NUMBER PATH ''$.total'',',
'           NESTED PATH ''$.items[*]'' COLUMNS (',
'             n            FOR ORDINALITY,',
'             viaje        NUMBER         PATH ''$.viaje_id'',',
'             calificacion NUMBER         PATH ''$.calificacion'',',
'             comentario   VARCHAR2(300)  PATH ''$.comentario'',',
'             fecha        VARCHAR2(30)   PATH ''$.fecha_creacion''))) j',
' WHERE j.n IS NOT NULL',
' ORDER BY j.n'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P50_PASAJERO'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500056939997460807)
,p_query_column_id=>5
,p_column_alias=>unistr('Calificaci\00F3n')
,p_column_display_sequence=>50
,p_column_heading=>unistr('Calificaci\00F3n')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500057042614460808)
,p_query_column_id=>6
,p_column_alias=>'Comentario'
,p_column_display_sequence=>60
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500056795423460805)
,p_query_column_id=>3
,p_column_alias=>'Fecha'
,p_column_display_sequence=>30
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500056525139460803)
,p_query_column_id=>1
,p_column_alias=>'Promedio del pasajero'
,p_column_display_sequence=>10
,p_column_heading=>'Promedio Del Pasajero'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500056689910460804)
,p_query_column_id=>2
,p_column_alias=>'Total calificaciones'
,p_column_display_sequence=>20
,p_column_heading=>'Total Calificaciones'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500056856256460806)
,p_query_column_id=>4
,p_column_alias=>'Viaje'
,p_column_display_sequence=>40
,p_column_heading=>'Viaje'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10387716510826096849)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(10387716013693096844)
,p_button_name=>'GUARDAR'
,p_static_id=>'guardar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Guardar calificaci\00F3n')
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10387716336435096847)
,p_name=>'P50_CALIFICACION'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10387716013693096844)
,p_prompt=>unistr('Calificaci\00F3n')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT LEVEL || CASE WHEN LEVEL = 1 THEN '' estrella'' ELSE '' estrellas'' END AS d, LEVEL AS r',
'  FROM dual CONNECT BY LEVEL <= 5',
' ORDER BY 2 DESC'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Selecciona --'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10387716456220096848)
,p_name=>'P50_COMENTARIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(10387716013693096844)
,p_prompt=>'Comentario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>300
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10387716293811096846)
,p_name=>'P50_PASAJERO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10387716013693096844)
,p_prompt=>'Pasajero'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre || '' '' || e.apellidos || '' ('' || e.documento || '')'' AS d,',
'       e.documento AS r',
'  FROM solicitudes s',
'  JOIN paradas p     ON p.id_parada = s.id_parada',
'  JOIN estudiantes e ON e.documento = s.documento',
' WHERE p.id_viaje = :P50_VIAJE',
'   AND s.estado = ''aceptada''',
' ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Selecciona un pasajero --'
,p_lov_cascade_parent_items=>'P50_VIAJE'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10387716131639096845)
,p_name=>'P50_VIAJE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10387716013693096844)
,p_prompt=>'Viaje completado'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Viaje '' || v.id_viaje || '' - '' || TO_CHAR(v.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') AS d,',
'       v.id_viaje AS r',
'  FROM viajes v',
'  JOIN vehiculos ve ON ve.placa = v.placa',
' WHERE ve.documento = UPPER(:APP_USER)',
'   AND v.estado = ''completado''',
' ORDER BY v.fecha_hora_salida DESC'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Selecciona un viaje --'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(10387716674328096850)
,p_validation_name=>unistr('Particip\00F3 en el viaje')
,p_static_id=>unistr('particip\00F3-en-el-viaje')
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  n NUMBER;',
'BEGIN',
'  SELECT COUNT(*) INTO n',
'    FROM viajes v',
'    JOIN vehiculos ve  ON ve.placa = v.placa',
'    JOIN paradas p     ON p.id_viaje = v.id_viaje',
'    JOIN solicitudes s ON s.id_parada = p.id_parada',
'   WHERE v.id_viaje  = :P50_VIAJE',
'     AND v.estado    = ''completado''',
'     AND ve.documento = UPPER(:APP_USER)',
'     AND s.documento = :P50_PASAJERO',
'     AND s.estado    = ''aceptada'';',
'  IF n = 0 THEN',
unistr('    RETURN ''Solo puedes calificar pasajeros de un viaje completado que t\00FA condujiste.'';'),
'  END IF;',
'  RETURN NULL;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_when_button_pressed=>wwv_flow_imp.id(10387716510826096849)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(19500057177723460809)
,p_name=>'New'
,p_static_id=>'new'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_PASAJERO'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(19500057238277460810)
,p_event_id=>wwv_flow_imp.id(19500057177723460809)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(19500056482003460802)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19500056392028460801)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Registrar calificaci\00F3n en MongoDB')
,p_static_id=>unistr('registrar-calificaci\00F3n-en-mongodb')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_body CLOB;',
'BEGIN',
'  SELECT JSON_OBJECT(',
'           ''viaje_id''           VALUE TO_NUMBER(:P50_VIAJE),',
'           ''pasajero_documento'' VALUE :P50_PASAJERO,',
'           ''calificacion''       VALUE TO_NUMBER(:P50_CALIFICACION),',
'           ''comentario''         VALUE :P50_COMENTARIO)',
'    INTO l_body FROM dual;',
'  wa_api.enviar(''POST'', ''/calificaciones'', l_body);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM_TEXT#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10387716510826096849)
,p_process_success_message=>unistr('Calificaci\00F3n registrada correctamente.')
,p_internal_uid=>19500056392028460801
,p_created_on=>wwv_flow_imp.dz('20261201203406Z')
,p_updated_on=>wwv_flow_imp.dz('20261201203406Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00051
begin
wwv_flow_imp_page.create_page(
 p_id=>51
,p_name=>unistr('Rese\00F1as recibidas')
,p_alias=>unistr('RESE\00D1AS-RECIBIDAS')
,p_step_title=>unistr('Rese\00F1as recibidas')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261201205019Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19507291858378669314)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201205020Z')
,p_updated_on=>wwv_flow_imp.dz('20261201205020Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19500059641845460834)
,p_plug_name=>unistr('Gestionar rese\00F1a')
,p_static_id=>unistr('gestionar-rese\00F1a')
,p_title=>unistr('Gestionar rese\00F1a')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201235432Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19500058568118460823)
,p_name=>unistr('Mis rese\00F1as recibidas')
,p_static_id=>unistr('mis-rese\00F1as-recibidas')
,p_title=>unistr('Mis rese\00F1as recibidas')
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TO_CHAR(TO_TIMESTAMP(SUBSTR(j.fecha, 1, 19), ''YYYY-MM-DD"T"HH24:MI:SS''), ''DD/MM/YYYY HH24:MI'') AS "Fecha",',
'       j.pasajero      AS "Pasajero",',
unistr('       j.calificacion  AS "Calificaci\00F3n",'),
'       j.comentario    AS "Comentario",',
'       UPPER(j.estado) AS "Estado",',
unistr('       CASE j.respondida WHEN ''true'' THEN ''S\00ED'' ELSE ''No'' END AS "\00BFRespondida?",'),
'       j.respuesta     AS "Respuesta",',
'       j.eliminada_por AS "Eliminada por",',
unistr('       j.votos         AS "Votos \00FAtiles"'),
'  FROM JSON_TABLE(',
'         wa_api.get(''/conductor/resenas?orden='' || NVL(:P51_ORDEN, ''fecha'')),',
'         ''$.items[*]'' COLUMNS (',
'           n             FOR ORDINALITY,',
'           fecha         VARCHAR2(40)   PATH ''$.fecha_creacion'',',
'           pasajero      VARCHAR2(150)  PATH ''$.pasajero_nombre'',',
'           calificacion  NUMBER         PATH ''$.calificacion'',',
'           comentario    VARCHAR2(1000) PATH ''$.comentario'',',
'           estado        VARCHAR2(20)   PATH ''$.estado'',',
'           respondida    VARCHAR2(5)    PATH ''$.respondida'',',
'           respuesta     VARCHAR2(1000) PATH ''$.respuesta_texto'',',
'           eliminada_por VARCHAR2(20)   PATH ''$.eliminada_por'',',
'           votos         NUMBER         PATH ''$.votos_utiles'')) j',
' ORDER BY j.n'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201235432Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500058926916460827)
,p_query_column_id=>3
,p_column_alias=>unistr('Calificaci\00F3n')
,p_column_display_sequence=>30
,p_column_heading=>unistr('Calificaci\00F3n')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500059088937460828)
,p_query_column_id=>4
,p_column_alias=>'Comentario'
,p_column_display_sequence=>40
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500059453684460832)
,p_query_column_id=>8
,p_column_alias=>'Eliminada por'
,p_column_display_sequence=>80
,p_column_heading=>'Eliminada Por'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500059132738460829)
,p_query_column_id=>5
,p_column_alias=>'Estado'
,p_column_display_sequence=>50
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500058700319460825)
,p_query_column_id=>1
,p_column_alias=>'Fecha'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500058866344460826)
,p_query_column_id=>2
,p_column_alias=>'Pasajero'
,p_column_display_sequence=>20
,p_column_heading=>'Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500059379623460831)
,p_query_column_id=>7
,p_column_alias=>'Respuesta'
,p_column_display_sequence=>70
,p_column_heading=>'Respuesta'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500059528812460833)
,p_query_column_id=>9
,p_column_alias=>unistr('Votos \00FAtiles')
,p_column_display_sequence=>90
,p_column_heading=>unistr('Votos \00DAtiles')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500059259206460830)
,p_query_column_id=>6
,p_column_alias=>unistr('\00BFRespondida?')
,p_column_display_sequence=>60
,p_column_heading=>unistr('\00BFrespondida?')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19500060088476460838)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(19500059641845460834)
,p_button_name=>'DESTACAR'
,p_static_id=>'destacar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Destacar'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19500060264005460840)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(19500059641845460834)
,p_button_name=>'ELIMINAR'
,p_static_id=>'eliminar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Eliminar rese\00F1a')
,p_button_position=>'NEXT'
,p_confirm_message=>unistr('\00BFSeguro? La rese\00F1a se eliminar\00E1 de tu perfil por violar las pol\00EDticas de convivencia.')
,p_created_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19500060166764460839)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(19500059641845460834)
,p_button_name=>'QUITAR_DESTACADA'
,p_static_id=>'quitar-destacada'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Quitar Destacada'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19500059977424460837)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19500059641845460834)
,p_button_name=>'RESPONDER'
,p_static_id=>'responder'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Publicar / editar respuesta'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261201235432Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235432Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19500058684849460824)
,p_name=>'P51_ORDEN'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19500058568118460823)
,p_item_default=>'fecha'
,p_prompt=>'Ordenar por'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Fecha'' d, ''fecha'' r FROM dual',
'UNION ALL',
unistr('SELECT ''Calificaci\00F3n'', ''calificacion'' FROM dual')))
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'page_action_on_selection', 'SUBMIT')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201235432Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235432Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19500059739946460835)
,p_name=>'P51_RESENA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19500059641845460834)
,p_prompt=>unistr('Rese\00F1a')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT SUBSTR(j.fecha, 1, 10) || '' | '' || j.pasajero || '' | '' || j.calificacion || '' estrellas | ''',
'       || CASE WHEN j.estado = ''destacada'' THEN ''[DESTACADA] '' END || SUBSTR(j.comentario, 1, 40) AS d,',
'       j.id AS r',
'  FROM JSON_TABLE(',
'         wa_api.get(''/conductor/resenas?orden=fecha''),',
'         ''$.items[*]'' COLUMNS (',
'           n            FOR ORDINALITY,',
'           id           VARCHAR2(50)   PATH ''$.id'',',
'           fecha        VARCHAR2(40)   PATH ''$.fecha_creacion'',',
'           pasajero     VARCHAR2(150)  PATH ''$.pasajero_nombre'',',
'           calificacion NUMBER         PATH ''$.calificacion'',',
'           comentario   VARCHAR2(1000) PATH ''$.comentario'',',
'           estado       VARCHAR2(20)   PATH ''$.estado'')) j',
' WHERE j.estado <> ''eliminada''',
' ORDER BY j.n'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>unistr('-- Selecciona una rese\00F1a --')
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201235432Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235432Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19500059811336460836)
,p_name=>'P51_RESPUESTA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19500059641845460834)
,p_prompt=>unistr('Respuesta p\00FAblica')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>1000
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201235432Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235432Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19500060599490460843)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Destacar rese\00F1a')
,p_static_id=>unistr('destacar-rese\00F1a')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  IF :P51_RESENA IS NULL THEN',
unistr('    raise_application_error(-20010, ''Selecciona una rese\00F1a.'');'),
'  END IF;',
'  wa_api.enviar(''PATCH'', ''/conductor/resenas/'' || :P51_RESENA || ''/destacada'', ''{"destacada": true}'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM_TEXT#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(19500060088476460838)
,p_process_success_message=>unistr('Rese\00F1a destacada.')
,p_internal_uid=>19500060599490460843
,p_created_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19500060428541460842)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Eliminar rese\00F1a')
,p_static_id=>unistr('eliminar-rese\00F1a')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  IF :P51_RESENA IS NULL THEN',
unistr('    raise_application_error(-20010, ''Selecciona una rese\00F1a.'');'),
'  END IF;',
'  wa_api.enviar(''DELETE'', ''/conductor/resenas/'' || :P51_RESENA);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM_TEXT#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(19500060264005460840)
,p_process_success_message=>unistr('Rese\00F1a eliminada de tu perfil (queda registrada con fecha y hora).')
,p_internal_uid=>19500060428541460842
,p_created_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19500060677114460844)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Quitar destacada'
,p_static_id=>'quitar-destacada'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  IF :P51_RESENA IS NULL THEN',
unistr('    raise_application_error(-20010, ''Selecciona una rese\00F1a.'');'),
'  END IF;',
'  wa_api.enviar(''PATCH'', ''/conductor/resenas/'' || :P51_RESENA || ''/destacada'', ''{"destacada": false}'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM_TEXT#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(19500060166764460839)
,p_process_success_message=>unistr('Rese\00F1a sin destacar.')
,p_internal_uid=>19500060677114460844
,p_created_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(19500060304249460841)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Responder rese\00F1a')
,p_static_id=>unistr('responder-rese\00F1a')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_body CLOB;',
'BEGIN',
'  IF :P51_RESENA IS NULL THEN',
unistr('    raise_application_error(-20010, ''Selecciona una rese\00F1a.'');'),
'  END IF;',
'  IF TRIM(:P51_RESPUESTA) IS NULL THEN',
'    raise_application_error(-20011, ''Escribe la respuesta.'');',
'  END IF;',
'  SELECT JSON_OBJECT(''texto'' VALUE :P51_RESPUESTA) INTO l_body FROM dual;',
'  wa_api.enviar(''PUT'', ''/resenas/'' || :P51_RESENA || ''/respuesta'', l_body);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM_TEXT#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(19500059977424460837)
,p_process_success_message=>'Respuesta publicada.'
,p_internal_uid=>19500060304249460841
,p_created_on=>wwv_flow_imp.dz('20261201235433Z')
,p_updated_on=>wwv_flow_imp.dz('20261201235433Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00052
begin
wwv_flow_imp_page.create_page(
 p_id=>52
,p_name=>'E3 - Comparativo por universidad'
,p_alias=>'E3-COMPARATIVO-POR-UNIVERSIDAD'
,p_step_title=>'E3 - Comparativo por universidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261202004119Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19553230915803749634)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261202004119Z')
,p_updated_on=>wwv_flow_imp.dz('20261202004119Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19500060764513460845)
,p_name=>'Conductores por universidad'
,p_static_id=>'conductores-por-universidad'
,p_title=>'Conductores por universidad'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH m AS (',
'  SELECT * FROM JSON_TABLE(',
'    wa_api.get(''/consultas/rfc3?universidad_id='' || NVL(:P52_UNIVERSIDAD, 1)),',
'    ''$.items[*]'' COLUMNS (',
'      doc       VARCHAR2(40) PATH ''$.conductor_documento'',',
'      promedio  NUMBER       PATH ''$.calificacion_promedio'',',
'      total     NUMBER       PATH ''$.total_resenas'',',
'      pct       NUMBER       PATH ''$.porcentaje_con_respuesta'',',
'      prom_zona NUMBER       PATH ''$.promedio_zonal'',',
'      dif       NUMBER       PATH ''$.diferencia_vs_zona'',',
'      debajo    VARCHAR2(5)  PATH ''$.por_debajo_promedio_zonal''))',
')',
'SELECT e.documento                    AS "Documento",',
'       e.nombre || '' '' || e.apellidos AS "Conductor",',
unistr('       m.promedio                     AS "Calificaci\00F3n promedio",'),
unistr('       NVL(m.total, 0)                AS "Total rese\00F1as",'),
'       m.pct                          AS "% con respuesta",',
'       m.prom_zona                    AS "Promedio zonal",',
'       m.dif                          AS "Diferencia vs zona",',
'       CASE m.debajo WHEN ''true''  THEN ''POR DEBAJO del promedio zonal''',
'                     WHEN ''false'' THEN ''Igual o por encima''',
unistr('                     ELSE ''Sin rese\00F1as'' END AS "Comparaci\00F3n"'),
'  FROM estudiantes e',
'  JOIN programas p ON p.id_programa = e.id_programa',
'  LEFT JOIN m      ON m.doc = e.documento',
' WHERE p.id_universidad = NVL(:P52_UNIVERSIDAD, 1)',
'   AND e.rol = ''CONDUCTOR''',
' ORDER BY m.promedio DESC NULLS LAST'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554024624259794301)
,p_query_column_id=>5
,p_column_alias=>'% con respuesta'
,p_column_display_sequence=>50
,p_column_heading=>'% Con Respuesta'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500061180574460849)
,p_query_column_id=>3
,p_column_alias=>unistr('Calificaci\00F3n promedio')
,p_column_display_sequence=>30
,p_column_heading=>unistr('Calificaci\00F3n Promedio')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554024930505794304)
,p_query_column_id=>8
,p_column_alias=>unistr('Comparaci\00F3n')
,p_column_display_sequence=>80
,p_column_heading=>unistr('Comparaci\00F3n')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500061077888460848)
,p_query_column_id=>2
,p_column_alias=>'Conductor'
,p_column_display_sequence=>20
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554024827113794303)
,p_query_column_id=>7
,p_column_alias=>'Diferencia vs zona'
,p_column_display_sequence=>70
,p_column_heading=>'Diferencia Vs Zona'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500060956906460847)
,p_query_column_id=>1
,p_column_alias=>'Documento'
,p_column_display_sequence=>10
,p_column_heading=>'Documento'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554024741183794302)
,p_query_column_id=>6
,p_column_alias=>'Promedio zonal'
,p_column_display_sequence=>60
,p_column_heading=>'Promedio Zonal'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19500061218437460850)
,p_query_column_id=>4
,p_column_alias=>unistr('Total rese\00F1as')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Total Rese\00F1as')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19500060819575460846)
,p_name=>'P52_UNIVERSIDAD'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19500060764513460845)
,p_item_default=>'1'
,p_prompt=>'Universidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'SELECT nombre d, id_universidad r FROM universidades ORDER BY id_universidad'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'page_action_on_selection', 'SUBMIT')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202004857Z')
,p_updated_on=>wwv_flow_imp.dz('20261202004857Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00053
begin
wwv_flow_imp_page.create_page(
 p_id=>53
,p_name=>unistr('E3 - Tablero de reputaci\00F3n (conductor)')
,p_alias=>unistr('E3-TABLERO-DE-REPUTACI\00D3N-CONDUCTOR')
,p_step_title=>unistr('E3 - Tablero de reputaci\00F3n (conductor)')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261202005147Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261202010448Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19554280809822118110)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261202005148Z')
,p_updated_on=>wwv_flow_imp.dz('20261202005148Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19554026131573794316)
,p_plug_name=>unistr('Evoluci\00F3n de la calificaci\00F3n')
,p_static_id=>unistr('evoluci\00F3n-de-la-calificaci\00F3n')
,p_title=>unistr('Evoluci\00F3n de la calificaci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261202010435Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010436Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(19554026290484794317)
,p_region_id=>wwv_flow_imp.id(19554026131573794316)
,p_chart_type=>'line'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261202010436Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010436Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(19554026348806794318)
,p_chart_id=>wwv_flow_imp.id(19554026290484794317)
,p_static_id=>'new_1'
,p_seq=>10
,p_name=>'New'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT j.mes, j.promedio',
'  FROM JSON_TABLE(',
'         wa_api.get(''/consultas/rfa1?desde='' || NVL(:P53_DESDE, ''2000-01-01'')',
'                    || CHR(38) || ''hasta='' || NVL(:P53_HASTA, ''2100-01-01'')),',
'         ''$.evolucion_mensual[*]'' COLUMNS (',
'           mes      VARCHAR2(7) PATH ''$.mes'',',
'           promedio NUMBER      PATH ''$.calificacion_promedio'')) j',
' ORDER BY j.mes'))
,p_ajax_items_to_submit=>'P53_HASTA'
,p_items_value_column_name=>'PROMEDIO'
,p_items_label_column_name=>'MES'
,p_line_style=>'solid'
,p_line_type=>'auto'
,p_marker_rendered=>'auto'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261202010436Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010436Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19554026465373794319)
,p_chart_id=>wwv_flow_imp.id(19554026290484794317)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261202010436Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010436Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19554026502974794320)
,p_chart_id=>wwv_flow_imp.id(19554026290484794317)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261202010436Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010436Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19554025017368794305)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19554025461908794309)
,p_name=>unistr('Indicadores de reputaci\00F3n')
,p_static_id=>unistr('indicadores-de-reputaci\00F3n')
,p_title=>unistr('Indicadores de reputaci\00F3n')
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT j.promedio   AS "Calificaci\00F3n promedio",'),
unistr('       j.total      AS "Total rese\00F1as recibidas",'),
'       j.pct        AS "% respondidas",',
unistr('       j.eliminadas AS "Rese\00F1as eliminadas",'),
unistr('       j.elim_cond  AS "Eliminadas por m\00ED",'),
'       j.destacadas AS "Destacadas"',
'  FROM JSON_TABLE(',
'         wa_api.get(''/consultas/rfa1?desde='' || NVL(:P53_DESDE, ''2000-01-01'')',
'                    || CHR(38) || ''hasta='' || NVL(:P53_HASTA, ''2100-01-01'')),',
'         ''$.indicadores'' COLUMNS (',
'           promedio   NUMBER PATH ''$.calificacion_promedio'',',
'           total      NUMBER PATH ''$.total_resenas_recibidas'',',
'           pct        NUMBER PATH ''$.porcentaje_respondidas'',',
'           eliminadas NUMBER PATH ''$.resenas_eliminadas'',',
'           elim_cond  NUMBER PATH ''$.eliminadas_por_el_conductor'',',
'           destacadas NUMBER PATH ''$.resenas_destacadas'')) j'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P53_HASTA'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010436Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554025790498794312)
,p_query_column_id=>3
,p_column_alias=>'% respondidas'
,p_column_display_sequence=>30
,p_column_heading=>'% Respondidas'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554025546943794310)
,p_query_column_id=>1
,p_column_alias=>unistr('Calificaci\00F3n promedio')
,p_column_display_sequence=>10
,p_column_heading=>unistr('Calificaci\00F3n Promedio')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554026028685794315)
,p_query_column_id=>6
,p_column_alias=>'Destacadas'
,p_column_display_sequence=>60
,p_column_heading=>'Destacadas'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554025949180794314)
,p_query_column_id=>5
,p_column_alias=>unistr('Eliminadas por m\00ED')
,p_column_display_sequence=>50
,p_column_heading=>unistr('Eliminadas Por M\00ED')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554025883653794313)
,p_query_column_id=>4
,p_column_alias=>unistr('Rese\00F1as eliminadas')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Rese\00F1as Eliminadas')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554025626515794311)
,p_query_column_id=>2
,p_column_alias=>unistr('Total rese\00F1as recibidas')
,p_column_display_sequence=>20
,p_column_heading=>unistr('Total Rese\00F1as Recibidas')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19554025375328794308)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19554025017368794305)
,p_button_name=>'FILTRAR'
,p_static_id=>'filtrar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Filtrar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19554025194490794306)
,p_name=>'P53_DESDE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19554025017368794305)
,p_item_default=>'2026-08-01'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19554025283132794307)
,p_name=>'P53_HASTA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19554025017368794305)
,p_item_default=>'2026-12-31'
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202005949Z')
,p_updated_on=>wwv_flow_imp.dz('20261202005949Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00054
begin
wwv_flow_imp_page.create_page(
 p_id=>54
,p_name=>unistr('E3 - Tablero de reputaci\00F3n (pasajero)')
,p_alias=>unistr('E3-TABLERO-DE-REPUTACI\00D3N-PASAJERO')
,p_step_title=>unistr('E3 - Tablero de reputaci\00F3n (pasajero)')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261202010717Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19556203092030211097)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10328419734233988321)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261202010718Z')
,p_updated_on=>wwv_flow_imp.dz('20261202010718Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19554027889200794333)
,p_plug_name=>unistr('Calificaci\00F3n recibida por mes')
,p_static_id=>unistr('calificaci\00F3n-recibida-por-mes')
,p_title=>unistr('Calificaci\00F3n recibida por mes')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(19554027922167794334)
,p_region_id=>wwv_flow_imp.id(19554027889200794333)
,p_chart_type=>'line'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(19554028048628794335)
,p_chart_id=>wwv_flow_imp.id(19554027922167794334)
,p_static_id=>'new_1'
,p_seq=>10
,p_name=>'New'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT j.mes, j.promedio',
'  FROM JSON_TABLE(',
'         wa_api.get(''/consultas/rfa2?desde='' || NVL(:P54_DESDE, ''2000-01-01'')',
'                    || CHR(38) || ''hasta='' || NVL(:P54_HASTA, ''2100-01-01'')),',
'         ''$.evolucion_recibida[*]'' COLUMNS (',
'           mes      VARCHAR2(7) PATH ''$.mes'',',
'           promedio NUMBER      PATH ''$.calificacion_promedio'')) j',
' ORDER BY j.mes'))
,p_ajax_items_to_submit=>'P54_DESDE,P54_HASTA'
,p_items_value_column_name=>'PROMEDIO'
,p_items_label_column_name=>'MES'
,p_line_style=>'solid'
,p_line_type=>'auto'
,p_marker_rendered=>'auto'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19554028137076794336)
,p_chart_id=>wwv_flow_imp.id(19554027922167794334)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(19554028205442794337)
,p_chart_id=>wwv_flow_imp.id(19554027922167794334)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19554026869078794323)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(19554027294918794327)
,p_name=>'Indicadores del pasajero'
,p_static_id=>'indicadores-del-pasajero'
,p_title=>'Indicadores del pasajero'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT j.escritas   AS "Rese\00F1as escritas",'),
unistr('       j.otorgada   AS "Calificaci\00F3n promedio otorgada",'),
unistr('       j.con_resp   AS "Rese\00F1as con respuesta",'),
unistr('       j.recibida   AS "Calificaci\00F3n promedio recibida",'),
'       j.total_rec  AS "Calificaciones recibidas"',
'  FROM JSON_TABLE(',
'         wa_api.get(''/consultas/rfa2?desde='' || NVL(:P54_DESDE, ''2000-01-01'')',
'                    || CHR(38) || ''hasta='' || NVL(:P54_HASTA, ''2100-01-01'')),',
'         ''$'' COLUMNS (',
'           escritas  NUMBER PATH ''$.total_resenas_escritas'',',
'           otorgada  NUMBER PATH ''$.calificacion_promedio_otorgada'',',
'           con_resp  NUMBER PATH ''$.resenas_con_respuesta'',',
'           recibida  NUMBER PATH ''$.calificacion_promedio_recibida'',',
'           total_rec NUMBER PATH ''$.total_calificaciones_recibidas'')) j'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P54_DESDE,P54_HASTA'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554027793191794332)
,p_query_column_id=>5
,p_column_alias=>'Calificaciones recibidas'
,p_column_display_sequence=>50
,p_column_heading=>'Calificaciones Recibidas'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554027436369794329)
,p_query_column_id=>2
,p_column_alias=>unistr('Calificaci\00F3n promedio otorgada')
,p_column_display_sequence=>20
,p_column_heading=>unistr('Calificaci\00F3n Promedio Otorgada')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554027627676794331)
,p_query_column_id=>4
,p_column_alias=>unistr('Calificaci\00F3n promedio recibida')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Calificaci\00F3n Promedio Recibida')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554027546408794330)
,p_query_column_id=>3
,p_column_alias=>unistr('Rese\00F1as con respuesta')
,p_column_display_sequence=>30
,p_column_heading=>unistr('Rese\00F1as Con Respuesta')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(19554027343081794328)
,p_query_column_id=>1
,p_column_alias=>unistr('Rese\00F1as escritas')
,p_column_display_sequence=>10
,p_column_heading=>unistr('Rese\00F1as Escritas')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(19554027167142794326)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(19554026869078794323)
,p_button_name=>'Filtrar'
,p_static_id=>'filtrar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Filtrar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19554026959958794324)
,p_name=>'P54_DESDE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(19554026869078794323)
,p_item_default=>'2026-08-01'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(19554027013344794325)
,p_name=>'P54_HASTA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(19554026869078794323)
,p_item_default=>'2026-12-31'
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261202011555Z')
,p_updated_on=>wwv_flow_imp.dz('20261202011555Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Wheels Alpes - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261102163918Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102222133Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_last_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10328425523561988338)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10387715647633096840)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(10328425523561988338)
,p_button_name=>'BUSCAR_VIAJES'
,p_static_id=>'buscar-viajes'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Buscar viajes sin iniciar sesi\00F3n')
,p_button_redirect_url=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261102222133Z')
,p_updated_on=>wwv_flow_imp.dz('20261102222133Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10328427042980988379)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(10328425523561988338)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10387715730736096841)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(10328425523561988338)
,p_button_name=>'REG_CONDUCTOR'
,p_static_id=>'reg-conductor'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Registrarme como conductor'
,p_button_redirect_url=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261102222133Z')
,p_updated_on=>wwv_flow_imp.dz('20261102222133Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10387715850672096842)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(10328425523561988338)
,p_button_name=>'REG_PASAJERO'
,p_static_id=>'reg-pasajero'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Registrarme como pasajero'
,p_button_redirect_url=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261102222133Z')
,p_updated_on=>wwv_flow_imp.dz('20261102222133Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10328426327434988378)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10328425523561988338)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10328426725530988379)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10328425523561988338)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10328425948903988377)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10328425523561988338)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10328431143786988385)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10328431143786988385
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10328430727172988384)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>10328430727172988384
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10328427484659988380)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10328427484659988380
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10328428477062988381)
,p_page_process_id=>wwv_flow_imp.id(10328427484659988380)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10328428993826988382)
,p_page_process_id=>wwv_flow_imp.id(10328427484659988380)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10328427925956988381)
,p_page_process_id=>wwv_flow_imp.id(10328427484659988380)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10328429335003988382)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10328429335003988382
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10328430339849988383)
,p_page_process_id=>wwv_flow_imp.id(10328429335003988382)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10328429837520988383)
,p_page_process_id=>wwv_flow_imp.id(10328429335003988382)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261102163919Z')
,p_updated_on=>wwv_flow_imp.dz('20261102163919Z')
,p_created_by=>'G,ORTEGON@UNIANDES.EDU.CO'
,p_updated_by=>'G,ORTEGON@UNIANDES.EDU.CO'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
