--------------------------------------------------------
--  DDL for Package LDAP_UTIL_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."LDAP_UTIL_PKG" AS

    g_ind_global_set        NUMBER := 0;
    g_ldap_host             VARCHAR2(100) := null;

    g_ldap_port             VARCHAR2(100) := null;
    g_ldap_base_dn          VARCHAR2(1000) := null;
    g_ldap_admin_cn         VARCHAR2(1000) := null;
    g_ldap_admin_password   VARCHAR2(100) := null;
    g_group_base_dn         VARCHAR2(1000) := null;  /*Base dn des groups
                                                , pourrait être différent du base dn
                                                  des utilisateurs*/

    g_username_attr         VARCHAR2(100) := null; /*Attribut contenant le code d'usager*/
    g_group_member_attr     VARCHAR2(100) := null; /*Attribut du groupe contenant la liste des usagers*/
    g_user_group_attr       VARCHAR2(100) := null;  /*Attribut de l'usager contenant les groupes dont il fait parti*/
    g_dn_attr               VARCHAR2(100) := null; /*Attribut du DN (identifiant unique, servant à la connection)*/
    g_group_name_attr       VARCHAR2(100) := null; /*Attribut contenant le nom du groupe*/


    /*----------------------------------------------------------------
        Auteur: Insum Solutions (par Reginald Horacius)
        Date : 21/03/2012
        Description : Cette procédure affecte les variables globales
                    du package .

    -----------------------------------------------------------------*/
    PROCEDURE set_globals;


    /*----------------------------------------------------------------
        Auteur: Insum Solutions (par Reginald Horacius)
        Description : Cette fonction fait l'authentification d'un usager
                    par LDAP (Active Directory).

    -----------------------------------------------------------------*/
    FUNCTION login_ldap (p_username IN VARCHAR2,p_password IN VARCHAR2) RETURN BOOLEAN;


    /*----------------------------------------------------------------
        Auteur: Insum Solutions (par Reginald Horacius)
        Date : 21/03/2012
        Description : Cette fonction vérifie si un utilisateur est dans un
                    groupe en particulier.

    -----------------------------------------------------------------*/
    FUNCTION is_member_of_group (p_group_cn in VARCHAR2, p_username in VARCHAR2) RETURN NUMBER;


    /*----------------------------------------------------------------
        Auteur: Insum Solutions (par Reginald Horacius)
        Date : 21/03/2012
        Description : Cette fonction retourne une liste des usagers dans un groupe.
                      Les usagers sont séparés par défaut par '~|~'.

    -----------------------------------------------------------------*/
    FUNCTION get_group_members (p_group_cn in VARCHAR2, p_delimiter in VARCHAR2 default '~|~') RETURN VARCHAR2;


    /*------------------------------------------------------
        Auteur : Insum Solutions (par Réginald Horacius)
        Date : 21/03/2012
        Description : Cette fonction retourne une liste des groupes d'un usager.
                      Les groupes sont séparés par '~|~'
    ********************************************************/
    FUNCTION get_user_group (p_username in VARCHAR2, p_delimiter in VARCHAR2 default '~|~') RETURN VARCHAR2;



    /*----------------------------------------------------------------
        Auteur: Insum Solutions (par Reginald Horacius)
        Description : Cette fonction retourne la valeur d'un attribut
                     d'un usager.

        Note:

        givenName   : First Name
        sn          : Last Name
        mail        : Email

    -----------------------------------------------------------------*/
    FUNCTION get_user_attribute (p_username IN VARCHAR2, p_attribute in VARCHAR2) RETURN VARCHAR2;

END LDAP_UTIL_PKG;

/
