"
A manifestation is the concrete physical rendering of one or more model elements by an artifact.
"
Class {
	#name : 'OPUMLManifestation',
	#superclass : 'OPUMLElement',
	#instVars : [
		'utilizedElement'
	],
	#category : 'OpenPonk-UML-Metamodel-Deployments',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Deployments'
}

{ #category : 'accessing - NamedElement' }
OPUMLManifestation >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLManifestation >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - Dependency' }
OPUMLManifestation >> clients [
	^ (sharedGeneralizations at: #Dependency) clients
]

{ #category : 'accessing - Dependency' }
OPUMLManifestation >> clients: aNamedElement [
	(sharedGeneralizations at: #Dependency) clients: aNamedElement
]

{ #category : 'initialization' }
OPUMLManifestation >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Abstraction.
	}
]

{ #category : 'initialization' }
OPUMLManifestation >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Dependency put: (OPUMLDependency newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Abstraction put: (OPUMLAbstraction newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Manifestation put: self.
]

{ #category : 'accessing - Abstraction' }
OPUMLManifestation >> mapping [
	^ (sharedGeneralizations at: #Abstraction) mapping
]

{ #category : 'accessing - Abstraction' }
OPUMLManifestation >> mapping: anOpaqueExpression [
	(sharedGeneralizations at: #Abstraction) mapping: anOpaqueExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLManifestation >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLManifestation >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLManifestation >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLManifestation >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLManifestation >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLManifestation >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self mapping ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - ParameterableElement' }
OPUMLManifestation >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLManifestation >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - NamedElement' }
OPUMLManifestation >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - Relationship' }
OPUMLManifestation >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self clients do: [ :each | collectedElements addIfNotPresent: each ].
	self suppliers do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLManifestation >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self clients asArray
]

{ #category : 'subsetting' }
OPUMLManifestation >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #suppliers ifTrue: [ ^ #( #utilizedElement: ) ].
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - Dependency' }
OPUMLManifestation >> suppliers [
	^ (sharedGeneralizations at: #Dependency) suppliers
]

{ #category : 'accessing - Dependency' }
OPUMLManifestation >> suppliers: aNamedElement [
	(sharedGeneralizations at: #Dependency) suppliers: aNamedElement
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLManifestation >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self suppliers asArray
]

{ #category : 'accessing - ParameterableElement' }
OPUMLManifestation >> templateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) templateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLManifestation >> templateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) templateParameter: aTemplateParameter
]

{ #category : 'accessing' }
OPUMLManifestation >> utilizedElement [
	"The model element that is utilized in the manifestation in an Artifact."
	^ utilizedElement
]

{ #category : 'accessing' }
OPUMLManifestation >> utilizedElement: aPackageableElement [
	"The model element that is utilized in the manifestation in an Artifact."
	| anOldUtilizedElement |
	anOldUtilizedElement := utilizedElement.
	utilizedElement := aPackageableElement.
	(OPUMLToOneLink on: self identity slot: #utilizedElement:)
		supersetSelectors: #( #suppliers );
		updateFrom: anOldUtilizedElement to: utilizedElement
]

{ #category : 'accessing - PackageableElement' }
OPUMLManifestation >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLManifestation >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
