"
A TemplateParameter exposes a ParameterableElement as a formal parameter of a template.
"
Class {
	#name : 'OPUMLTemplateParameter',
	#superclass : 'OPUMLElement',
	#instVars : [
		'default',
		'ownedParameteredElement',
		'ownedDefault',
		'parameteredElement',
		'signature'
	],
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'accessing' }
OPUMLTemplateParameter >> default [
	"The ParameterableElement that is the default for this formal TemplateParameter."
	^ default
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> default: aParameterableElement [
	"The ParameterableElement that is the default for this formal TemplateParameter."
	| anOldDefault |
	anOldDefault := default.
	default := aParameterableElement.
	(OPUMLToOneLink on: self identity slot: #default:)
		updateFrom: anOldDefault to: default
]

{ #category : 'initialization' }
OPUMLTemplateParameter >> initializeDirectGeneralizations [
	directGeneralizations := {
	}
]

{ #category : 'initialization' }
OPUMLTemplateParameter >> initializeSharedGeneralizations [
	sharedGeneralizations at: #TemplateParameter put: self.
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> ownedDefault [
	"The ParameterableElement that is owned by this TemplateParameter for the purpose of providing a default."
	^ ownedDefault
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> ownedDefault: aParameterableElement [
	"The ParameterableElement that is owned by this TemplateParameter for the purpose of providing a default."
	| anOldOwnedDefault |
	anOldOwnedDefault := ownedDefault.
	ownedDefault := aParameterableElement.
	(OPUMLToOneLink on: self identity slot: #ownedDefault:)
		beComposite;
		supersetSelectors: #( #default: );
		updateFrom: anOldOwnedDefault to: ownedDefault
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedDefault ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedParameteredElement ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> ownedParameteredElement [
	"The ParameterableElement that is owned by this TemplateParameter for the purpose of exposing it as the parameteredElement."
	^ ownedParameteredElement
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> ownedParameteredElement: aParameterableElement [
	"The ParameterableElement that is owned by this TemplateParameter for the purpose of exposing it as the parameteredElement."
	| anOldOwnedParameteredElement |
	anOldOwnedParameteredElement := ownedParameteredElement.
	ownedParameteredElement := aParameterableElement.
	(OPUMLToOneLink on: self identity slot: #ownedParameteredElement:)
		oppositeToOne: #owningTemplateParameter:;
		beComposite;
		supersetSelectors: #( #parameteredElement: );
		updateFrom: anOldOwnedParameteredElement to: ownedParameteredElement
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> parameteredElement [
	"The ParameterableElement exposed by this TemplateParameter."
	^ parameteredElement
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> parameteredElement: aParameterableElement [
	"The ParameterableElement exposed by this TemplateParameter."
	| anOldParameteredElement |
	anOldParameteredElement := parameteredElement.
	parameteredElement := aParameterableElement.
	(OPUMLToOneLink on: self identity slot: #parameteredElement:)
		oppositeToOne: #templateParameter:;
		updateFrom: anOldParameteredElement to: parameteredElement
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> signature [
	"The TemplateSignature that owns this TemplateParameter."
	^ signature
]

{ #category : 'accessing' }
OPUMLTemplateParameter >> signature: aTemplateSignature [
	"The TemplateSignature that owns this TemplateParameter."
	| anOldSignature |
	anOldSignature := signature.
	signature := aTemplateSignature.
	(OPUMLToOneLink on: self identity slot: #signature:)
		oppositeToMany: #ownedParameters;
		updateFrom: anOldSignature to: signature
]

{ #category : 'subsetting' }
OPUMLTemplateParameter >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #default: ifTrue: [ ^ #( #ownedDefault: ) ].
	aSlotSelector == #parameteredElement: ifTrue: [ ^ #( #ownedParameteredElement: ) ].
	^ #(  )
]
